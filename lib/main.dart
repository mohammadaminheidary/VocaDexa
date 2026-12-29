import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/providers/database_providers.dart';

void main() {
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
