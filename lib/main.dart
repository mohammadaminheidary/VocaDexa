import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/providers/database_providers.dart';

void main() {
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString(
      'assets/fonts/BricolageGrotesque-OFL.txt',
    );
    yield LicenseEntryWithLineBreaks(['Bricolage Grotesque'], license);
  });
  runApp(
    ProviderScope(
      child: Consumer(
        builder: (context, ref, child) {
          ref.watch(databaseInitializationProvider);
          return child!;
        },
        child: const VocaDexaApp(),
      ),
    ),
  );
}
