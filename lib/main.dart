import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'session.dart';
import 'view/storefront.dart';

void main() => runApp(const LabApp());

class DeskBloc extends Bloc<Command, Session> {
  DeskBloc() : super(const Session()) {
    on<Filter>((event, emit) => emit(state.handle(event)));
    on<Mark>((event, emit) => emit(state.handle(event)));
    on<Buy>((event, emit) => emit(state.handle(event)));
    on<Adjust>((event, emit) => emit(state.handle(event)));
    on<Drop>((event, emit) => emit(state.handle(event)));
    on<Pay>((event, emit) => emit(state.handle(event)));
    on<Appearance>((event, emit) => emit(state.handle(event)));
  }
}

class LabApp extends StatelessWidget {
  const LabApp({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => DeskBloc(),
        child: BlocBuilder<DeskBloc, Session>(
          builder: (ctx, session) => Storefront(session, ctx.read<DeskBloc>().add),
        ),
      );
}
