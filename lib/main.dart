import 'package:appshop/color/colors.dart';
import 'package:appshop/providers/cart_provider.dart';
import 'package:appshop/providers/favorite_provider.dart';
import 'package:appshop/providers/home_provider.dart';
import 'package:appshop/providers/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:appshop/pages/main_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: HomeProvider()),
        ChangeNotifierProvider.value(value: CartProvider()),
        ChangeNotifierProvider.value(value: FavoriteProvider()),
        ChangeNotifierProvider.value(value: TransactionProvider())
      ],
      child: MaterialApp(
        title: 'Shop App',
        debugShowMaterialGrid: false,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
            primarySwatch: MyColor().myColor,
            brightness: Brightness.light,
            // visualDensity: VisualDensity.adaptivePlatformDensity,
            primaryColor: MyColor().myColor,
            iconTheme: IconThemeData(
              color: Colors.white,
            )),
        home: MyHomePage(title: 'Shop App'),
      ),
    );
  }
}
