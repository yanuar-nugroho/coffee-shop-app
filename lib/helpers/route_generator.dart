import 'package:appshop/pages/pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppShopRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (ctx) => Pages(settings.arguments));
        break;
    case '/edit_profile':
        return MaterialPageRoute(builder: (ctx) => Pages(settings.arguments));
        break;
    case '/cart':
        return MaterialPageRoute(builder: (ctx) => Pages(settings.arguments));
        break;
    case '/favorite':
        return MaterialPageRoute(builder: (ctx) => Pages(settings.arguments));
        break;
    case '/':
        return MaterialPageRoute(builder: (ctx) => Pages(settings.arguments));
        break;
      default:
    }
  }
}
