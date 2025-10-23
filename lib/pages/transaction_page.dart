import 'package:appshop/components/transaction_card_component.dart';
import 'package:appshop/providers/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TransactionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final transactionProvider = Provider.of<TransactionProvider>(context);
    return Scaffold(
        appBar: AppBar(
          title: Text("Transaction"),
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.start,
                children: List.generate(
                    transactionProvider.transaction.length,
                    (index) => TransactionCardComponent(
                        transactionProvider.transaction[0]))),
          ),
        ));
  }
}
