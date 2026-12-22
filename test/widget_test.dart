import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sun_stickers/catalog/products.dart';
import 'package:sun_stickers/main.dart';
import 'package:sun_stickers/session.dart';

void main() {
  const initial = Session();
  final ball = products.firstWhere((p) => p.title == 'Ball');
  final apple = products.firstWhere((p) => p.title == 'Apple');

  test('Повторная покупка объединяется с первой строкой', () {
    final first = initial.handle(Buy(ball, 2));
    final second = first.handle(Buy(ball, 1));
    expect(first.cart.lines.single.units, 2);
    expect(second.cart.lines.single.units, 3);
    expect(second.cart.due, 50);
  });

  test('Корзина не зависит от категории', () {
    final s = initial.handle(Buy(ball, 3)).handle(Buy(apple, 1))
        .handle(const Filter(Group.fruit));
    expect(s.visible, contains(apple));
    expect(s.visible, isNot(contains(ball)));
    expect(s.cart.due, 60);
    expect(s.handle(Adjust(ball, 0)).cart.due, 60);
    expect(s.handle(Adjust(ball, 2)).cart.due, 45);
    expect(s.handle(Drop(ball)).cart.due, 15);
    expect(s.handle(const Filter(Group.all)).visible, hasLength(22));
  });

  test('Сначала показывается последняя отметка', () {
    final s = initial.handle(Mark(ball)).handle(Mark(apple));
    expect(s.bookmarks.list, [apple, ball]);
    expect(s.handle(Mark(ball)).bookmarks.list, [apple]);
  });

  test('После оплаты сохраняются настройки и отметки', () {
    final s = initial.handle(const Appearance()).handle(Mark(apple))
        .handle(Buy(apple, 2)).handle(const Pay());
    expect(s.dark, isTrue);
    expect(s.bookmarks.list.single, apple);
    expect(s.cart.charge, 0);
    expect(s.cart.lines, isEmpty);
  });

  testWidgets('Добавление из каталога, избранное и заказ', (tester) async {
    tester.view.physicalSize = const Size(480, 920);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const LabApp());
    await tester.pumpAndSettle();

    Future<void> tap(Finder target) async {
      await tester.tap(target.hitTestable().first);
      await tester.pumpAndSettle();
    }

    await tap(find.text('Игрушки'));
    expect(find.text('Apple'), findsNothing);
    await tap(find.text('Ball'));
    await tap(find.byTooltip('В избранное'));
    await tap(find.byTooltip('Больше'));
    await tap(find.text(r'Добавить за $30'));
    await tap(find.text(r'Добавить за $15'));
    await tap(find.text('Заказ'));
    expect(find.text(r'Оформить за $50'), findsOneWidget);
    await tap(find.byTooltip('Меньше'));
    expect(find.text(r'Оформить за $35'), findsOneWidget);
    await tap(find.byTooltip('Удалить позицию'));
    expect(find.text('Заказ пока пуст'), findsOneWidget);
    await tap(find.text('Избранное'));
    await tap(find.text('Ball'));
    await tap(find.text(r'Добавить за $15'));
    await tap(find.byTooltip('Снять отметку'));
    expect(find.text('Нет отмеченных стикеров'), findsOneWidget);
    await tap(find.text('Заказ'));
    await tap(find.text(r'Оформить за $20'));
    expect(find.text('Заказ пока пуст'), findsOneWidget);
    await tap(find.byTooltip('Оформление'));
    expect(tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
        ThemeMode.dark);
  });
}
