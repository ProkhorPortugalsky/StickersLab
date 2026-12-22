import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';

import 'session.dart';
import 'view/storefront.dart';

void main() => runApp(const LabApp());

Session reduce(Session value, dynamic cmd) {
  return cmd is Command ? value.handle(cmd) : value;
}

class LabApp extends StatefulWidget {
  const LabApp({super.key});

  @override
  State<LabApp> createState() => _LabAppState();
}

class _LabAppState extends State<LabApp> {
  final desk = Store<Session>(reduce, initialState: const Session());

  @override
  void dispose() {
    desk.teardown();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => StoreProvider<Session>(
        store: desk,
        child: StoreBuilder<Session>(
          builder: (_, store) => Storefront(
            store.state, (cmd) => store.dispatch(cmd),
          ),
        ),
      );
}
