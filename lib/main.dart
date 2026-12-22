import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart' as mx;

import 'session.dart';
import 'view/storefront.dart';

void main() => runApp(LabApp());

class Desk {
  final current = mx.Observable(const Session());

  void submit(Command cmd) => mx.runInAction(() {
    current.value = current.value.handle(cmd);
  });
}

class LabApp extends StatelessWidget {
  LabApp({super.key});
  final desk = Desk();

  @override
  Widget build(BuildContext context) => Observer(
        builder: (_) => Storefront(
          desk.current.value, desk.submit,
        ),
      );
}
