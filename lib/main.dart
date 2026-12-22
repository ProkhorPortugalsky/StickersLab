import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'session.dart';
import 'view/storefront.dart';

void main() => runApp(const LabApp());

final desk = StateProvider<Session>((ref) => const Session());

class DeskView extends ConsumerWidget {
  const DeskView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void submit(Command cmd) {
      ref.read(desk.notifier).update((old) => old.handle(cmd));
    }

    return Storefront(ref.watch(desk), submit);
  }
}

class LabApp extends StatelessWidget {
  const LabApp({super.key});

  @override
  Widget build(BuildContext context) => const ProviderScope(child: DeskView());
}
