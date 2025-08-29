import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:income_expense/model/transaction_model.dart';

ValueNotifier<List<TransactionModel>> transactionListNotifier =
    ValueNotifier([]);

Future<void> add(TransactionModel value) async {
  final transactionDB = await Hive.openBox<TransactionModel>('transaction');
  final _id = await transactionDB.add(value);
  value.id = _id;
  transactionListNotifier.value.add(value);
  transactionListNotifier.notifyListeners();
}

Future<void> getall() async {
  final transactionDB = await Hive.openBox<TransactionModel>('transaction');
  transactionListNotifier.value.clear();

  for (var key in transactionDB.keys) {
    final value = transactionDB.get(key);
    if (value != null) {
      value.id = key;
      transactionListNotifier.value.add(value);
    }
  }

  transactionListNotifier.notifyListeners();
}

Future<void> delete(int id) async {
  final transactionDB = await Hive.openBox<TransactionModel>('transaction');
  await transactionDB.delete(id);
  getall();
}

Future<void> updaion(int id, TransactionModel updatedvalue) async {
  final transactionDB = await Hive.openBox<TransactionModel>('transaction');
  await transactionDB.put(id, updatedvalue);
  int index = transactionListNotifier.value.indexWhere(
    (element) => element.id == id,
  );
  if (index != -1) {
    updatedvalue.id = id;
    transactionListNotifier.value[index] = updatedvalue;
    transactionListNotifier.notifyListeners();
  }
}
