import 'package:hive/hive.dart';
import 'package:income_expense/model/login_model.dart';

const String userBoxName = 'logins';
Box<LoginModel> get userBox => Hive.box<LoginModel>(userBoxName);

Future<String> signupHive(LoginModel newUser) async {
  final exists = userBox.values.any((user) => user.name == newUser.name);
  if (exists) {
    return 'Username already exists';
  }

  newUser.id = DateTime.now().millisecondsSinceEpoch;

  // await userBox.put(id, newUser);
  await userBox.add(newUser);
  print("✅ User saved: ${newUser.name}, total users: ${userBox.length}");

  return 'Signup Successful';
}

Future<LoginModel?> loginHive(String name, String password) async {
  try {
    final user = userBox.values.firstWhere(
      (u) =>
          u.name.trim().toLowerCase() == name.trim().toLowerCase() &&
          u.password.trim() == password.trim(),
    );
    print("🎉 Login Success: ${user.name}");
    return user; // ✅ return the found user
  } catch (e) {
    print("❌ Login Failed: $e");
    return null; // ✅ return null if not found
  }
}
