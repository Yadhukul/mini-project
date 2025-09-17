import 'package:hive_flutter/hive_flutter.dart';
part 'login_model.g.dart';

@HiveType(typeId: 1)
class LoginModel extends HiveObject {
  @HiveField(0)
  int? id;
  @HiveField(1)
  String name;

  @HiveField(2)
  String password;

  @HiveField(3)
  String email;

  @HiveField(4)
  String number;

  LoginModel({
    this.id,
    required this.name,
    required this.password,
    required this.email,
    required this.number,
  });
}
