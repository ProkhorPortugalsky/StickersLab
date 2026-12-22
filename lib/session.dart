import 'catalog/bookmarks.dart';
import 'catalog/products.dart';
import 'order/cart.dart';

sealed class Command {
  const Command();
}

class Filter extends Command {
  final Group group;
  const Filter(this.group);
}

class Mark extends Command {
  final Product item;
  const Mark(this.item);
}

class Buy extends Command {
  final Product item;
  final int units;
  const Buy(this.item, this.units);
}

class Adjust extends Command {
  final Product item;
  final int units;
  const Adjust(this.item, this.units);
}

class Drop extends Command {
  final Product item;
  const Drop(this.item);
}

class Pay extends Command {
  const Pay();
}

class Appearance extends Command {
  const Appearance();
}

class Session {
  final Group group;
  final Cart cart;
  final Bookmarks bookmarks;
  final bool dark;

  const Session({
    this.group = Group.all,
    this.cart = const Cart.empty(),
    this.bookmarks = const Bookmarks.empty(),
    this.dark = false,
  });

  List<Product> get visible => products
      .where((p) => group == Group.all || p.group == group)
      .toList();

  Session handle(Command command) {
    final updatedCart = switch (command) {
      Buy c => cart.add(c.item, c.units),
      Adjust c => cart.resize(c.item, c.units),
      Drop c => cart.delete(c.item),
      Pay() => const Cart.empty(),
      _ => cart,
    };
    return Session(
      group: command is Filter ? command.group : group,
      cart: updatedCart,
      bookmarks: command is Mark ? bookmarks.toggle(command.item) : bookmarks,
      dark: command is Appearance ? !dark : dark,
    );
  }
}
