import 'package:flutter/foundation.dart';
import '../models/product.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<int> _ids = {};

  int  get count        => _ids.length;
  bool isFav(int id)    => _ids.contains(id);

  List<Product> getFavorites(List<Product> all) =>
      all.where((p) => _ids.contains(p.id)).toList();

  void toggle(int id) {
    _ids.contains(id) ? _ids.remove(id) : _ids.add(id);
    notifyListeners();
  }
}
