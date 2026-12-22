import 'products.dart';

class Bookmarks {
  final List<Product> list;
  const Bookmarks.empty() : list = const [];
  Bookmarks._(List<Product> items) : list = List.unmodifiable(items);

  Bookmarks toggle(Product item) {
    final copy = list.toList();
    if (!copy.remove(item)) copy.insert(0, item);
    return Bookmarks._(copy);
  }
}
