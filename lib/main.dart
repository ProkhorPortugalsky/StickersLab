import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'session.dart';
import 'view/storefront.dart';

void main() => runApp(const LabApp());

class DeskCubit extends Cubit<Session> {
  DeskCubit() : super(const Session());

  void finishOrder() {
    if (state.cart.lines.isNotEmpty) emit(state.handle(const Pay()));
  }

  void submit(Command cmd) {
    if (cmd is Pay) {
      finishOrder();
    } else {
      emit(state.handle(cmd));
    }
  }
}

class LabApp extends StatelessWidget {
  const LabApp({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => DeskCubit(),
        child: BlocBuilder<DeskCubit, Session>(
          builder: (ctx, session) => Storefront(session, ctx.read<DeskCubit>().submit),
        ),
      );
}
