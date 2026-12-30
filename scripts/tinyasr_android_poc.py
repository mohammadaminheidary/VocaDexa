#!/usr/bin/env python3
"""Build the pinned Android debug library or install verified private model files."""

import argparse
import gzip
import hashlib
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import tempfile
from urllib.request import urlopen

ROOT = Path(__file__).resolve().parents[1]
PINS = json.loads((ROOT / "assets/tinyasr/android-poc.json").read_text())
TARGET = "aarch64-linux-android"
PACKAGE = "com.vocadexa.vocadexa"


def run(*args, **kwargs):
    return subprocess.run(args, check=True, **kwargs)


def build(cache, sdk, cargo):
    version = subprocess.check_output([cargo, "--version"], text=True).split()[1]
    if version != PINS["rustVersion"]:
        raise SystemExit(f"Use Cargo/Rust {PINS['rustVersion']} for this pinned build.")
    revision = PINS["engineRevision"]
    source = cache / f"engine-{revision}"
    if not source.exists():
        # The upstream repository also contains weights. Fetch only build inputs.
        with tempfile.TemporaryDirectory(dir=cache) as scratch:
            checkout = Path(scratch) / "source"
            run("git", "init", "-q", str(checkout))
            git = ("git", "-C", str(checkout))
            run(*git, "remote", "add", "origin", PINS["engineRepository"])
            run(*git, "config", "remote.origin.promisor", "true")
            run(*git, "config", "remote.origin.partialclonefilter", "blob:none")
            run(*git, "sparse-checkout", "set", "--no-cone", "/src/", "/include/",
                "/Cargo.toml", "/README.md", "/LICENSE")
            run(*git, "fetch", "--depth", "1", "--filter=blob:none", "origin", revision)
            run(*git, "checkout", "--detach", "FETCH_HEAD")
            checkout.rename(source)
    if subprocess.check_output(
        ["git", "-C", str(source), "rev-parse", "HEAD"], text=True
    ).strip() != revision:
        raise SystemExit("The local TinyASR source does not match the manifest.")
    if subprocess.run(["git", "-C", str(source), "diff", "--quiet", "HEAD"]).returncode:
        raise SystemExit("The local TinyASR source has tracked modifications.")

    host = {"Darwin": "darwin-x86_64", "Linux": "linux-x86_64"}.get(platform.system())
    if host is None:
        raise SystemExit("Run the ARM64 build on macOS or Linux.")
    tools = sdk / "ndk" / PINS["ndkVersion"] / "toolchains/llvm/prebuilt" / host / "bin"
    linker = tools / f"{TARGET}24-clang"
    if not linker.is_file():
        raise SystemExit(f"Install Android NDK {PINS['ndkVersion']}.")
    target_dir = cache / "target"
    env = os.environ | {
        "CARGO_TARGET_AARCH64_LINUX_ANDROID_LINKER": str(linker),
        "CARGO_TARGET_AARCH64_LINUX_ANDROID_RUSTFLAGS": "-C link-arg=-Wl,-z,max-page-size=16384",
    }
    run(cargo, "rustc", "--manifest-path", str(source / "Cargo.toml"), "--release",
        "--offline", "--features", "c-api", "--lib", "--crate-type", "cdylib",
        "--target", TARGET, "--target-dir", str(target_dir), env=env)
    output = ROOT / "build/tinyasr"
    abi = output / "jniLibs/arm64-v8a"
    abi.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(target_dir / TARGET / "release/libtinyasr.so", abi / "libtinyasr.so")
    notices = output / "assets/tinyasr"
    notices.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(source / "LICENSE", notices / "LICENSE")
    print("ARM64 TinyASR debug library staged under build/tinyasr.")


def verify(file, sha256):
    with file.open("rb") as data:
        if hashlib.file_digest(data, "sha256").hexdigest() != sha256:
            raise SystemExit(f"Failed SHA-256 verification for {file.name}.")


def install(cache, sdk, device):
    adb = (str(sdk / "platform-tools/adb"), "-s", device)
    revision = PINS["modelRevision"]
    pack = cache / revision
    pack.mkdir(exist_ok=True)
    private_dir = f"files/tinyasr/{revision}"
    run(*adb, "shell", "run-as", PACKAGE, "mkdir", "-p", private_dir)
    for entry in PINS["files"]:
        name = entry["name"]
        model = pack / name
        if not model.exists():
            with tempfile.TemporaryDirectory(dir=pack) as scratch:
                archive = Path(scratch) / f"{name}.gz"
                url = f"{PINS['modelRepository']}/resolve/{revision}/models/{archive.name}"
                with urlopen(url, timeout=60) as response, archive.open("wb") as output:
                    shutil.copyfileobj(response, output)
                verify(archive, entry["archiveSha256"])
                extracted = Path(scratch) / name
                with gzip.open(archive, "rb") as source, extracted.open("wb") as output:
                    shutil.copyfileobj(source, output)
                verify(extracted, entry["sha256"])
                extracted.replace(model)
        verify(model, entry["sha256"])
        target = f"{private_dir}/{name}"
        # The debug package reads a file only after this same-directory rename.
        with model.open("rb") as data:
            run(*adb, "shell", "-T",
                f"run-as {PACKAGE} sh -c 'cat > {target}.tmp && mv {target}.tmp {target}'",
                stdin=data)
        digest = subprocess.check_output(
            [*adb, "shell", "run-as", PACKAGE, "sha256sum", target], text=True
        ).split()[0]
        if digest != entry["sha256"]:
            run(*adb, "shell", "run-as", PACKAGE, "rm", target)
            raise SystemExit(f"Device copy of {name} failed verification.")
    print("Verified English/Persian model files installed in private debug storage.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("build", "install"))
    parser.add_argument("--sdk", type=Path, default=os.environ.get("ANDROID_HOME"))
    parser.add_argument("--cache", type=Path, default=Path(tempfile.gettempdir()) / "vocadexa-tinyasr")
    parser.add_argument("--cargo", default="cargo")
    parser.add_argument("--device", help="Explicit ADB device serial for install")
    args = parser.parse_args()
    if args.sdk is None:
        parser.error("Set ANDROID_HOME or pass --sdk.")
    cache = args.cache.resolve()
    if cache.is_relative_to(ROOT):
        parser.error("Keep the cache and weights outside the repository.")
    cache.mkdir(parents=True, exist_ok=True)
    if args.action == "build":
        build(cache, args.sdk, args.cargo)
    elif args.device:
        install(cache, args.sdk, args.device)
    else:
        parser.error("Pass --device when installing.")


if __name__ == "__main__":
    main()
