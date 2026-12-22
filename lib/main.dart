import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'session.dart';
import 'view/storefront.dart';

void main() => runApp(const LabApp());

class Desk extends GetxController {
  Session current = const Session();

  void submit(Command cmd) {
    current = current.handle(cmd);
    update();
  }
}

class LabApp extends StatelessWidget {
  const LabApp({super.key});

  @override
  Widget build(BuildContext context) => GetBuilder<Desk>(
        init: Desk(),
        builder: (desk) => Storefront(desk.current, desk.submit),
      );
}
