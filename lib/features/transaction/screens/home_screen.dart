import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../data/models/transaction_model.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  double _calculateBalance(List<TransactionModel> transactions) {
    double total = 0;
    for (var trx in transactions) {
      if (trx.isIncome) {
        total += trx.amount;
      } else {
        total -= trx.amount;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<TransactionModel>('transactions');

    return Scaffold(
      appBar: AppBar(title: const Text("Finance Tracker"), centerTitle: true),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),

      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<TransactionModel> box, _) {
          final transactions = box.values.toList();

          final balance = _calculateBalance(transactions);

          return Column(
            children: [
              Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Total Balance",
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Rp ${balance.toStringAsFixed(0)}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: transactions.isEmpty
                    ? const Center(child: Text("Belum ada transaksi"))
                    : ListView.builder(
                        itemCount: transactions.length,
                        itemBuilder: (context, index) {
                          final trx = transactions[index];

                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: trx.isIncome
                                  ? Colors.green
                                  : Colors.red,
                              child: Icon(
                                trx.isIncome
                                    ? Icons.arrow_downward
                                    : Icons.arrow_upward,
                                color: Colors.white,
                              ),
                            ),
                            title: Text(trx.title),
                            subtitle: Text(
                              "${trx.date.day}/${trx.date.month}/${trx.date.year}",
                            ),
                            trailing: Text(
                              (trx.isIncome ? "+ " : "- ") + "Rp ${trx.amount}",
                              style: TextStyle(
                                color: trx.isIncome ? Colors.green : Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            onLongPress: () {
                              box.deleteAt(index);
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
