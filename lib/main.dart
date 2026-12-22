import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'session.dart';
import 'view/storefront.dart';

void main() => runApp(const LabApp());

class Desk extends ValueNotifier<Session> {
  Desk() : super(const Session());

  void submit(Command cmd) => value = value.handle(cmd);
}

class LabApp extends StatelessWidget {
  const LabApp({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (_) => Desk(),
        child: Builder(builder: (context) {
          final desk = context.watch<Desk>();
          return Storefront(desk.value, desk.submit);
        }),
      );
}
