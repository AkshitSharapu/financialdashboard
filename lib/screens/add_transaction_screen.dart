import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/finance_provider.dart';
import '../models/transaction_model.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final descCtrl = TextEditingController();
  final amtCtrl = TextEditingController();
  TransactionType type = TransactionType.expense;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: descCtrl,
            decoration: const InputDecoration(labelText: 'Description'),
          ),
          TextField(
            controller: amtCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Amount'),
          ),
          DropdownButton<TransactionType>(
            value: type,
            items: const [
              DropdownMenuItem(
                value: TransactionType.income,
                child: Text('Income'),
              ),
              DropdownMenuItem(
                value: TransactionType.expense,
                child: Text('Expense'),
              ),
            ],
            onChanged: (v) => setState(() => type = v!),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              context.read<FinanceProvider>().addTransaction(
                FinanceTransaction(
                  description: descCtrl.text,
                  amount: double.parse(amtCtrl.text),
                  type: type,
                  date: DateTime.now(),
                ),
              );
              descCtrl.clear();
              amtCtrl.clear();
            },
            child: const Text('Add Transaction'),
          ),
        ],
      ),
    );
  }
}
