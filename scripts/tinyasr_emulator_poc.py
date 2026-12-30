#!/usr/bin/env python3
"""Verify English/Persian TinyASR through a local emulator's microphone."""

import argparse
from pathlib import Path
import re
import subprocess
import sys
import time
import wave

import grpc
from emulator_controller_pb2 import AudioFormat, AudioPacket
from emulator_controller_pb2_grpc import EmulatorControllerStub

PACKAGE = "com.vocadexa.vocadexa"
PERMISSION = "android.permission.RECORD_AUDIO"


def invoke(*args, **kwargs):
    return subprocess.run(args, check=True, text=True, **kwargs)


def inject(stub, credentials, fixture):
    with wave.open(str(fixture), "rb") as source:
        audio_format = (source.getframerate(), source.getnchannels(), source.getsampwidth())
        if audio_format != (16000, 1, 2) or source.getcomptype() != "NONE":
            raise SystemExit(f"Expected mono 16 kHz PCM16 WAV: {fixture}")
        silence = b"\0" * 640

        def packets():
            format = AudioFormat(samplingRate=16000, channels=AudioFormat.Mono,
                                 format=AudioFormat.AUD_FMT_S16,
                                 mode=AudioFormat.MODE_REAL_TIME)
            due = time.monotonic()

            def wait_for_frame():
                nonlocal due
                due += .02
                time.sleep(max(0, due - time.monotonic()))

            yield AudioPacket(format=format, audio=silence)
            for _ in range(10):
                wait_for_frame()
                yield AudioPacket(audio=silence)
            while frame := source.readframes(320):
                wait_for_frame()
                yield AudioPacket(audio=frame)
            for _ in range(10):
                wait_for_frame()
                yield AudioPacket(audio=silence)

        stub.injectAudio(packets(), metadata=credentials, timeout=20)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--adb", default="adb")
    parser.add_argument("--discovery", type=Path, required=True,
                        help="Local emulator pid_*.ini discovery file")
    parser.add_argument("--english", type=Path, required=True, help="Mono 16 kHz PCM16 WAV")
    parser.add_argument("--persian", type=Path, required=True, help="Mono 16 kHz PCM16 WAV")
    args = parser.parse_args()
    fixtures = {"en": args.english, "fa": args.persian}
    for file in fixtures.values():
        if not file.is_file():
            parser.error(f"Fixture missing: {file}")

    discovery = dict(
        line.split("=", 1) for line in args.discovery.read_text().splitlines() if "=" in line
    )
    serial = f"emulator-{int(discovery['port.serial'])}"
    port = int(discovery["grpc.port"])
    credentials = (("authorization", f"Bearer {discovery['grpc.token']}"),)
    adb = (args.adb, "-s", serial, "shell")

    def state(*args):
        return invoke(*adb, *args, capture_output=True).stdout.strip()

    airplane = state("cmd", "connectivity", "airplane-mode")
    wifi = state("settings", "get", "global", "wifi_on")
    if airplane not in ("enabled", "disabled") or wifi not in ("0", "1"):
        raise SystemExit("Could not determine the emulator's existing radio state.")
    granted = bool(re.search(
        r"android\.permission\.RECORD_AUDIO: granted=true",
        state("dumpsys", "package", PACKAGE),
    ))
    try:
        invoke(*adb, "input", "keyevent", "KEYCODE_WAKEUP")
        invoke(*adb, "wm", "dismiss-keyguard")
        if not granted:
            invoke(*adb, "pm", "grant", PACKAGE, PERMISSION)
        invoke(*adb, "cmd", "connectivity", "airplane-mode", "enable")
        invoke(*adb, "svc", "wifi", "disable")
        if state("cmd", "connectivity", "airplane-mode") != "enabled" or state(
            "settings", "get", "global", "wifi_on"
        ) != "0":
            raise SystemExit("The emulator did not go offline.")
        print("Emulator offline (airplane mode on, Wi-Fi off).", flush=True)
        with grpc.insecure_channel(f"127.0.0.1:{port}") as channel:
            stub = EmulatorControllerStub(channel)
            tests = subprocess.Popen(
                ["flutter", "test", "--no-pub", "--no-uninstall", "-d", serial, "--reporter", "expanded",
                 "--dart-define=VOCADEXA_TINYASR_POC=true", "integration_test/tinyasr_poc_test.dart"],
                stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
            )
            try:
                for line in tests.stdout:
                    print(line, end="", flush=True)
                    if matched := re.search(r"TINYASR_AUDIO_READY (en|fa)\b", line):
                        inject(stub, credentials, fixtures[matched[1]])
                        print(f"Emulator audio input delivered for {matched[1]}.", flush=True)
                if tests.wait():
                    raise SystemExit(tests.returncode)
            finally:
                if tests.poll() is None:
                    tests.terminate()
                    tests.wait(timeout=10)
    finally:
        # Restore every setting even if a prior restore action fails.
        restore = [
            ("cmd", "connectivity", "airplane-mode", "enable" if airplane == "enabled" else "disable"),
            ("svc", "wifi", "enable" if wifi == "1" else "disable"),
        ]
        if not granted:
            restore.append(("pm", "revoke", PACKAGE, PERMISSION))
        for command in restore:
            if subprocess.run((*adb, *command)).returncode:
                print("Could not restore an emulator setting:", command[0], file=sys.stderr)


if __name__ == "__main__":
    main()
