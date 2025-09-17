import 'package:hive_flutter/adapters.dart';
part 'transaction_model.g.dart';

@HiveType(typeId: 2)
class TransactionModel extends HiveObject {
  @HiveField(0)
  int? id;

  @HiveField(1)
  String type;

  @HiveField(2)
  String name;

  @HiveField(3)
  String amount;

  @HiveField(4)
  String date;

  @HiveField(5)
  int userid;

  TransactionModel(
      {required this.id,
      required this.type,
      required this.name,
      required this.amount,
      required this.date,
      required this.userid});
}
