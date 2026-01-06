enum TransactionType { income, expense }

class FinanceTransaction {
  final String description;
  final double amount;
  final TransactionType type;
  final DateTime date;

  FinanceTransaction({
    required this.description,
    required this.amount,
    required this.type,
    required this.date,
  });
}
