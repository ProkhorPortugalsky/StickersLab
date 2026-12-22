import 'package:flutter/material.dart';

import '../catalog/products.dart';
import '../session.dart';

class Quantity extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  const Quantity(this.value, this.onChanged, {super.key});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        tooltip: 'Меньше',
        onPressed: value == 1 ? null : () => onChanged(value - 1),
        icon: const Icon(Icons.remove_circle_outline),
      ),
      Text('$value шт.'),
      IconButton(
        tooltip: 'Больше',
        onPressed: () => onChanged(value + 1),
        icon: const Icon(Icons.add_circle_outline),
      ),
    ],
  );
}

class ProductRow extends StatefulWidget {
  final Product product;
  final bool marked;
  final ValueChanged<Command> send;
  const ProductRow(this.product, this.marked, this.send, {super.key});

  @override
  State<ProductRow> createState() => _ProductRowState();
}

class _ProductRowState extends State<ProductRow> {
  int units = 1;

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return Card(
      child: ExpansionTile(
        leading: Image.asset(p.picture, width: 50),
        title: Text(p.title),
        subtitle: Text('\$${p.cost} за штуку'),
        onExpansionChanged: (open) {
          if (!open) setState(() => units = 1);
        },
        childrenPadding: const EdgeInsets.only(bottom: 12),
        children: [
          Image.asset(p.picture, height: 120),
          Text('${sections[p.group.index]} · рейтинг ${p.rating} / 5'),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Quantity(units, (n) => setState(() => units = n)),
            IconButton(
              tooltip: widget.marked ? 'Снять отметку' : 'В избранное',
              icon: Icon(widget.marked ? Icons.star : Icons.star_border),
              onPressed: () => widget.send(Mark(p)),
            ),
          ]),
          FilledButton.icon(
            icon: const Icon(Icons.add_shopping_cart),
            label: Text('Добавить за \$${p.cost * units}'),
            onPressed: () {
              widget.send(Buy(p, units));
              setState(() => units = 1);
            },
          ),
        ],
      ),
    );
  }
}
