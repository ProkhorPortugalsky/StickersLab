import '../catalog/products.dart';

class Line {
  final Product product;
  final int units;
  const Line(this.product, this.units);

  int get sum => units * product.cost;
}

class Cart {
  final List<Line> lines;
  const Cart.empty() : lines = const [];
  Cart._(Iterable<Line> items) : lines = List.unmodifiable(items);

  int get goods => lines.fold(0, (sum, line) => sum + line.sum);
  int get charge => lines.isEmpty ? 0 : 5;
  int get due => goods + charge;

  Cart add(Product item, int units) {
    if (units <= 0) return this;
    final copy = lines.toList();
    final index = copy.indexWhere((line) => line.product == item);
    if (index < 0) {
      copy.add(Line(item, units));
    } else {
      copy[index] = Line(item, copy[index].units + units);
    }
    return Cart._(copy);
  }

  Cart resize(Product item, int units) {
    if (units < 1) return this;
    return Cart._(lines.map((line) =>
        line.product == item ? Line(item, units) : line));
  }

  Cart delete(Product item) =>
      Cart._(lines.where((line) => line.product != item));
}
