import 'package:flutter/material.dart';

import '../order/cart.dart';
import '../session.dart';
import '../ui_kit/app_assets.dart';
import 'product_row.dart';

class CheckoutPage extends StatelessWidget {
  final Cart cart;
  final ValueChanged<Command> send;
  const CheckoutPage(this.cart, this.send, {super.key});

  @override
  Widget build(BuildContext context) {
    if (cart.lines.isEmpty) {
      return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        Flexible(child: Image.asset(AppAsset.emptyCart, height: 125)),
        const Text('Заказ пока пуст'),
      ]));
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final line in cart.lines)
          Card(child: Column(children: [
            ListTile(
              leading: Image.asset(line.product.picture, width: 44),
              title: Text(line.product.title),
              subtitle: Text('Сумма строки: \$${line.sum}'),
              trailing: IconButton(
                tooltip: 'Удалить позицию',
                onPressed: () => send(Drop(line.product)),
                icon: const Icon(Icons.close),
              ),
            ),
            Quantity(line.units, (n) => send(Adjust(line.product, n))),
          ])),
        const Divider(height: 28),
        Text('Стикеры: \$${cart.goods}'),
        Text('Сбор: \$${cart.charge}'),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: () => send(const Pay()),
          child: Text('Оформить за \$${cart.due}'),
        ),
      ],
    );
  }
}
