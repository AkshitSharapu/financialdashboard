import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class FinanceProvider extends ChangeNotifier {
  final List<FinanceTransaction> _transactions = [];

  List<FinanceTransaction> get transactions => _transactions;

  void addTransaction(FinanceTransaction tx) {
    _transactions.add(tx);
    notifyListeners();
  }

  List<FinanceTransaction> get thisMonthTransactions {
    final now = DateTime.now();
    return _transactions.where((t) =>
      t.date.month == now.month && t.date.year == now.year
    ).toList();
  }

  double get income => thisMonthTransactions
      .where((t) => t.type == TransactionType.income)
      .fold(0, (s, t) => s + t.amount);

  double get expense => thisMonthTransactions
      .where((t) => t.type == TransactionType.expense)
      .fold(0, (s, t) => s + t.amount);

  double get balance => income - expense;
}
