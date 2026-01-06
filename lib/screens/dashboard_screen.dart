import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/finance_provider.dart';
import '../widgets/balance_card.dart';
import '../widgets/monthly_chart.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FinanceProvider>();

    final screens = [
      Column(
        children: [
          const BalanceCard(),
          const SizedBox(height: 12),
          const SizedBox(height: 160, child: MonthlyChart()),
          const SizedBox(height: 12),
          Expanded(
            child: ListView(
              children: provider.thisMonthTransactions
                  .map((t) => TransactionTile(transaction: t))
                  .toList(),
            ),
          ),
        ],
      ),
      const AddTransactionScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Financial Dashboard'),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: Drawer(
        child: Column(
          children: [
            const DrawerHeader(
              child: Text('Menu', style: TextStyle(fontSize: 20)),
            ),
            ListTile(
              leading: const Icon(Icons.bar_chart),
              title: const Text('Charts'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: screens[index],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'Add',
          ),
        ],
      ),
    );
  }
}
