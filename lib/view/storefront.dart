import 'package:flutter/material.dart';

import '../catalog/products.dart';
import '../session.dart';
import '../ui_kit/app_assets.dart';
import 'checkout.dart';
import 'product_row.dart';

class Storefront extends StatelessWidget {
  final Session data;
  final ValueChanged<Command> send;
  const Storefront(this.data, this.send, {super.key});

  Widget rows(List<Product> items) {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: items.length,
      itemBuilder: (_, i) => ProductRow(
        items[i], data.bookmarks.list.contains(items[i]), send,
        key: ValueKey(items[i].title),
      ),
    );
  }

  Widget catalog() => Column(children: [
    SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(children: [
        for (final g in Group.values)
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: ChoiceChip(
              label: Text(sections[g.index]),
              selected: g == data.group,
              onSelected: (_) => send(Filter(g)),
            ),
          ),
      ]),
    ),
    Expanded(child: rows(data.visible)),
  ]);

  @override
  Widget build(BuildContext context) {
    final saved = data.bookmarks.list;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Stickers Lab',
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.deepPurple,
      ),
      themeMode: data.dark ? ThemeMode.dark : ThemeMode.light,
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Stickers Lab'),
            actions: [
              IconButton(
                tooltip: 'Оформление',
                icon: Icon(data.dark ? Icons.light_mode : Icons.dark_mode),
                onPressed: () => send(const Appearance()),
              ),
            ],
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Стикеры'),
                Tab(text: 'Избранное'),
                Tab(text: 'Заказ'),
              ],
            ),
          ),
          body: SafeArea(
            child: TabBarView(children: [
              catalog(),
              if (saved.isEmpty)
                Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Flexible(child: Image.asset(AppAsset.emptyFavorite, height: 125)),
                  const Text('Нет отмеченных стикеров'),
                ]))
              else
                rows(saved),
              CheckoutPage(data.cart, send),
            ]),
          ),
        ),
      ),
    );
  }
}
