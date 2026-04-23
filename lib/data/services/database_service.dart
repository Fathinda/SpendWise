import 'package:hive/hive.dart';
import '../models/transaction_model.dart';

class DatabaseService {
  final Box<TransactionModel> box =
      Hive.box<TransactionModel>('transactions');

  List<TransactionModel> getTransactions() {
    return box.values.toList();
  }

  void addTransaction(TransactionModel transaction) {
    box.add(transaction);
  }

  void deleteTransaction(int index) {
    box.deleteAt(index);
  }
}