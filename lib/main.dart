import 'package:flutter/material.dart';

import 'session.dart';
import 'view/storefront.dart';

void main() => runApp(const LabApp());

class LabApp extends StatefulWidget {
  const LabApp({super.key});

  @override
  State<LabApp> createState() => _LabAppState();
}

class _LabAppState extends State<LabApp> {
  final session = ValueNotifier(const Session());

  void submit(Command cmd) {
    session.value = session.value.handle(cmd);
  }

  @override
  void dispose() {
    session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Session>(
        valueListenable: session,
        builder: (_, value, child) => Storefront(value, submit),
      );
}
