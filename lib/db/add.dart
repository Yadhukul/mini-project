import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:income_expense/model/transaction_model.dart';

ValueNotifier<List<TransactionModel>> transactionListNotifier =
    ValueNotifier([]);

final Box<TransactionModel> transactionDB =
    Hive.box<TransactionModel>('transaction');

Future<void> addTransaction(TransactionModel value, int userId) async {
  // always link transaction to current user
  value.userid = userId;

  final _id = await transactionDB.add(value);
  value.id = _id;

  transactionListNotifier.value.add(value);
  transactionListNotifier.notifyListeners();
}

Future<void> getAllTransactions(int userId) async {
  transactionListNotifier.value.clear();

  for (var key in transactionDB.keys) {
    final value = transactionDB.get(key);
    if (value != null && value.userid == userId) {
      value.id = key;
      transactionListNotifier.value.add(value);
    }
  }

  transactionListNotifier.notifyListeners();
}

Future<void> deleteTransaction(int id, int userId) async {
  await transactionDB.delete(id);
  await getAllTransactions(userId);
}

Future<void> updateTransaction(
    int id, TransactionModel updatedValue, int userId) async {
  updatedValue.userid = userId; // keep user link
  await transactionDB.put(id, updatedValue);

  int index = transactionListNotifier.value.indexWhere((e) => e.id == id);
  if (index != -1) {
    updatedValue.id = id;
    transactionListNotifier.value[index] = updatedValue;
    transactionListNotifier.notifyListeners();
  }
}
