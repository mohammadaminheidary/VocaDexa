import 'package:flutter/material.dart';

/// Minimal application shell; feature UI and providers land in later phases.
class VocaDexaApp extends StatelessWidget {
  const VocaDexaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VocaDexa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: const Scaffold(body: Center(child: Text('VocaDexa'))),
    );
  }
}
