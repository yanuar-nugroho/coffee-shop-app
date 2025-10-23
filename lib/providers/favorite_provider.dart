import 'package:appshop/models/product_models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class FavoriteProvider extends ChangeNotifier {
  Map<String, Product> _favorites = {};
  Map<String, Product> get favorites {
    return {..._favorites};
  }

  addFavorite({@required Product product, @required BuildContext context}) {
    String snaptext;
    if (_favorites.containsKey(product.code)) {
      _favorites.remove(product.code);
      snaptext = "${product.name} telah dihapus dari favorit";
    } else {
      _favorites.putIfAbsent(product.code, () => product);
      snaptext = "${product.name} telah ditambahkan ke favorit";
    }
    print(_favorites);
    final snackbar = SnackBar(
      content: Text(snaptext),
    );
    // ignore: deprecated_member_use
    Scaffold.of(context).showSnackBar(snackbar);
    notifyListeners();
  }

  isContain(Product product) {
    return _favorites.containsKey(product.code);
  }
}
