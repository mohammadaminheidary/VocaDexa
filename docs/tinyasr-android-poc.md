# TinyASR Android proof of concept

The Add new word form can use the Android microphone with a debug build and the `VOCADEXA_TINYASR_POC` Dart define. This build targets ARM64. It records mono PCM16 at 16 kHz, feeds the samples to TinyASR through Dart FFI on a worker isolate, and returns cumulative partial and final text. It requests microphone permission on demand and keeps audio in memory during dictation.

The [pin manifest](../assets/tinyasr/android-poc.json) specifies the Apache 2.0 engine revision, model revision, SHA-256 hashes, and build tools. The bilingual model uses one language per session and the Silero VAD file is a separate dependency. [Pinned TinyASR license](https://github.com/dkaraush/tinyasr/blob/c2e03f26442ab2e4b9e14c3919a85eede2f86d84/LICENSE), [Pinned model card](https://huggingface.co/TelegramMessenger/TinyASR/tree/0b8ad96c026b90e3d47e20fa2b3d7b0c87a68239), [Silero VAD license](https://github.com/snakers4/silero-vad/blob/master/LICENSE)

## Build and provision

Install Rust 1.101.0 with the `aarch64-linux-android` target, Android NDK 28.2.13676358, and Python 3.11 or later. Use an ARM64 Android emulator or test device. Run from the repository root with `ANDROID_HOME` set to the Android SDK and substitute its ADB serial below.

```sh
python3 scripts/tinyasr_android_poc.py build
flutter build apk --debug --target-platform android-arm64 --dart-define=VOCADEXA_TINYASR_POC=true
"$ANDROID_HOME/platform-tools/adb" -s emulator-5554 install -r build/app/outputs/flutter-apk/app-debug.apk
python3 scripts/tinyasr_android_poc.py install --device emulator-5554
```

The build sparse-checks out engine source into a temporary cache and stages `libtinyasr.so` and its license under the ignored `build/tinyasr/` directory. The provisioning script downloads pinned archives outside the repository, verifies both archive and extracted hashes, and copies verified files into the debug app's private `files/tinyasr/<model-revision>/` directory. The worker checks the installed file hashes before loading a model. The debug APK carries the library, license, and pin metadata. The device model and VAD files live in app-private storage. Standard builds retain the dictation demo.

## Verify on the emulator

Use the emulator's authenticated local `injectAudio` RPC to feed known speech through the same AudioRecord path used by the form. Prepare mono 16 kHz PCM16 WAV fixtures outside the repository. The English test expects “breeze” and “trees”, for example a local synthesized reading of “A gentle breeze moved through the trees. The weather was lovely.” The Persian test expects “سلام” and “فارسی”. For that fixture, concatenate the two spoken samples below with short silences and repeat the first word. The clips are resampled for verification. [Diako1971, Persian سلام, CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Fa-%D8%B3%D9%84%D8%A7%D9%85.ogg), [Negahbaan, Persian فارسی, CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Farsi.ogg)

In a temporary Python environment with `grpcio` and `grpcio-tools`, generate modules from your Android Emulator SDK's `emulator/lib/emulator_controller.proto`. Pass the running emulator's local discovery file and your fixtures. On macOS, the discovery files are in `~/Library/Caches/TemporaryItems/avd/running/`.

```sh
python -m grpc_tools.protoc -I "$ANDROID_HOME/emulator/lib" \
  --python_out=/tmp --grpc_python_out=/tmp "$ANDROID_HOME/emulator/lib/emulator_controller.proto"
PYTHONPATH=/tmp python scripts/tinyasr_emulator_poc.py \
  --adb "$ANDROID_HOME/platform-tools/adb" --discovery /path/to/pid_ID.ini \
  --english /path/to/english.wav --persian /path/to/persian.wav
```

The test temporarily enables airplane mode and disables Wi-Fi, feeds each fixture after microphone capture starts, and checks known words in both a pre-stop update and the final transcript. It reports timings and match status without printing transcript text. The emulator script restores the initial radio and microphone permission settings and keeps the installation using `--no-uninstall`.

## Emulator results

The ARM64 Pixel 8 emulator on Android 17 (API 37) passed both microphone-to-TinyASR tests in airplane mode with Wi-Fi off. The authenticated host RPC delivered the prerecorded test signal into the emulator's virtual microphone. Android AudioRecord and the Dart FFI adapter handled the input.

| Language | Non-empty live updates | First update after microphone ready | Stop to final result |
| --- | ---: | ---: | ---: |
| English | 10 | 918 ms | 97 ms |
| Persian | 7 | 1,515 ms | 351 ms |

These figures are from one emulator run and include fixture delivery. Physical-device performance and broader recognition accuracy require separate measurements.

The opt-in app build was also checked through Add new word. Android presented its runtime microphone permission prompt, and the English headword and Persian meaning fields both displayed live updates and retained the final text after Stop.
