import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class TransactionTile extends StatelessWidget {
  final FinanceTransaction transaction;

  const TransactionTile({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(transaction.description),
      trailing: Text(
        '₹${transaction.amount}',
        style: TextStyle(
          color: transaction.type == TransactionType.income
              ? Colors.green
              : Colors.red,
        ),
      ),
    );
  }
}
