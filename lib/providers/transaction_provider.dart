import 'package:appshop/models/product_models.dart';
import 'package:appshop/models/transaction_model.dart';
import 'package:flutter/foundation.dart';

class TransactionProvider extends ChangeNotifier {
  List<Transaction> _transactions = [
    Transaction(
        id: "1",
        date: "12-12-2020",
        discount: "0",
        invoice: "#4567CYTDACAS",
        products: [
          Product(
              code: "AYM123",
              description:
                  "Nostrud cupidatat excepteur et qui incididunt nulla ea mollit. Cupidatat deserunt qui eu culpa esse elit duis. Nostrud ipsum nisi ut in laborum cillum nulla eu ut culpa pariatur. Non laboris sit consequat occaecat. Pariatur laborum ipsum eiusmod enim adipisicing enim nostrud ut reprehenderit eiusmod aliquip voluptate officia deserunt. Occaecat eu adipisicing eu reprehenderit occaecat nisi ut velit veniam dolore velit aute minim enim. In Lorem esse ad non culpa elit occaecat occaecat amet ut nostrud velit cillum velit.",
              img:
                  "https://asset-a.grid.id/crop/0x0:0x0/700x465/photo/grid/original/145580_ayam.gif",
              name: "Daging Ayam Super",
              price: "13000"),
          Product(
              code: "BBQ123",
              description:
                  "Nostrud cupidatat excepteur et qui incididunt nulla ea mollit. Cupidatat deserunt qui eu culpa esse elit duis. Nostrud ipsum nisi ut in laborum cillum nulla eu ut culpa pariatur. Non laboris sit consequat occaecat. Pariatur laborum ipsum eiusmod enim adipisicing enim nostrud ut reprehenderit eiusmod aliquip voluptate officia deserunt. Occaecat eu adipisicing eu reprehenderit occaecat nisi ut velit veniam dolore velit aute minim enim. In Lorem esse ad non culpa elit occaecat occaecat amet ut nostrud velit cillum velit.",
              img:
                  "https://cdns.klimg.com/merdeka.com/i/w/news/2019/04/20/1073841/content_images/670x335/20200731225310-1-ilustrasi-saus-bbq-002-tantri-setyorini.jpg",
              name: "Saus Barbeque",
              price: "5000"),
        ],
        status: "Sedang Dikirim",
        subtotal_price: "18000",
        total_price: "18000"),
  ];

  List<Transaction> get transaction {
    return [..._transactions];
  }

  void addTransaction(Transaction transaction) {
    _transactions.add(transaction);
  }

  clear() {
    _transactions.clear();
  }
}
