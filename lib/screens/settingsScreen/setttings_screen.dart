import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:income_expense/model/login_model.dart';
import 'package:income_expense/screens/editProfile/editProfile_screen.dart';
import 'package:income_expense/screens/loginScreen/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  final int userId; // ✅ logged-in userId from Bottombar

  const SettingsScreen({super.key, required this.userId});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  LoginModel? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadUserFromDb();
  }

  Future<void> _loadUserFromDb() async {
    final box = Hive.box<LoginModel>('logins');
    final user = box.values.firstWhere(
      (u) => u.id == widget.userId,
      orElse: () => LoginModel(
        id: -1,
        name: "Guest",
        email: "No Email",
        password: "",
        number: '',
      ),
    );

    setState(() {
      _currentUser = user;
    });
  }

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // ✅ clears isLoggedIn & userId
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const ScreenLogin()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          "Settings",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: _currentUser == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Column(
                  children: [
                    const CircleAvatar(
                      radius: 40,
                      child: Icon(Icons.person, size: 50),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _currentUser?.name ?? "Guest",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      _currentUser?.email ?? "No Email",
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) =>
                              EditprofileScreen(userId: widget.userId),
                        ));
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text("Edit Profile"),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                ListTile(
                  tileColor: Colors.white,
                  leading: const Icon(Icons.lock),
                  title: const Text("Change Password"),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {},
                ),
                ListTile(
                  tileColor: Colors.white,
                  leading: const Icon(Icons.notifications),
                  title: const Text("Notifications"),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {},
                ),
                ListTile(
                  tileColor: Colors.white,
                  leading: const Icon(Icons.help_outline),
                  title: const Text("Help & Support"),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {},
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () => _logout(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  icon: const Icon(Icons.logout),
                  label: const Text("Logout"),
                ),
              ],
            ),
    );
  }
}
