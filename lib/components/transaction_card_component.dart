import 'package:appshop/models/transaction_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TransactionCardComponent extends StatelessWidget {
  Transaction transaction;
  TransactionCardComponent(this.transaction);
  double _labelHeight = 40;
  @override
  Widget build(BuildContext context) {
    final mainHeight = MediaQuery.of(context).size.height * 0.3;
    final mainWidth = MediaQuery.of(context).size.width * 0.9;
    return Container(
      margin: EdgeInsets.only(top: 5, bottom: 10),
      height: mainHeight,
      width: mainWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        children: [
          Container(
            height: _labelHeight,
            width: mainWidth,
            alignment: Alignment.center,
            child: Text(transaction.status),
            decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(5), topRight: Radius.circular(5))),
          ),
          Container(
            height: mainHeight - _labelHeight,
            width: mainWidth,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(5),
                    bottomRight: Radius.circular(5))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(transaction.date),
                      Text(transaction.invoice),
                    ],
                  ),
                ),
                Container(
                  // color: Colors.pink,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                              height: 60,
                              width: 60,
                              color: Colors.grey,
                              child: Image.network(
                                transaction.products[0].img,
                                fit: BoxFit.cover,
                              )),
                          Container(
                            margin: EdgeInsets.only(left: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(transaction.products[0].name),
                                Text(
                                    "${NumberFormat.currency(locale: "id", symbol: "Rp ", decimalDigits: 0).format(int.parse(transaction.products[0].price))}")
                              ],
                            ),
                          ),
                        ],
                      ),
                      Container(
                        child: Text("3x"),
                      )
                    ],
                  ),
                ),
                Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(transaction.products.length > 1
                          ? "dan ${transaction.products.length - 1} produk lainnya"
                          : ""),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("Total Harga"),
                          Text(
                              "${NumberFormat.currency(locale: "id", symbol: "Rp ", decimalDigits: 0).format(300000)}"),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
