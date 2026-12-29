# Device tests
Run `flutter test integration_test/database_test.dart -d <device-id>` to verify native SQLite initialization in private application storage. The test writes and reopens a local vocabulary item and its outbox using the app's database configuration. Use an offline emulator to exercise the runtime without network access.
