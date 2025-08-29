import 'package:flutter/material.dart';
import 'package:income_expense/screens/bottombar/bottombar_screen.dart';
import 'package:income_expense/screens/signup/signUp_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ScreenLogin extends StatefulWidget {
  const ScreenLogin({super.key});

  @override
  State<ScreenLogin> createState() => _ScreenLoginState();
}

class _ScreenLoginState extends State<ScreenLogin> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passWordControler = TextEditingController();
  bool _isObscure = true;
  void login() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedname = prefs.getString('name');
    String? savedpass = prefs.getString('password');
    if (_nameController.text == savedname &&
        _passWordControler.text == savedpass) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Login Successful"),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context) => const Bottombar(),
      ));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Username or Password is incorrect"),
        backgroundColor: Colors.red,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(backgroundColor: const Color.fromARGB(255, 96, 112, 254)),
      backgroundColor: const Color.fromARGB(255, 45, 60, 193),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 100,
              width: double.infinity,
              color: const Color.fromARGB(255, 96, 112, 254),
            ),
            SizedBox(
              width: double.infinity,
              child: Image.asset(
                'asset/loginimage.jpg',
              ),
            ),
            // Container(
            //   height: 100,
            //   color: Color.fromARGB(255, 45, 60, 193),
            // ),
            const SizedBox(
              height: 40,
            ),
            Expanded(
                child: Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(40),
                            topRight: Radius.circular(40))),
                    width: double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 12.6,
                          ),
                          const Text(
                            'Sign in',
                            style: TextStyle(
                                color: Color.fromARGB(255, 41, 136, 214),
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          TextFormField(
                            controller: _nameController,
                            decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.person),
                                hint: const Text('Name'),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 12),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20))),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          TextFormField(
                            controller: _passWordControler,
                            obscureText: _isObscure,
                            decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.lock),
                                hintText: 'Password',
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 12),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20)),
                                suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        _isObscure = !_isObscure;
                                      });
                                    },
                                    icon: Icon(_isObscure
                                        ? Icons.visibility_off
                                        : Icons.visibility))),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  login();
                                },
                                child: const Text(
                                  'Sign in',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color.fromARGB(255, 45, 60, 193),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 3,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('Im new user.'),
                              const SizedBox(
                                width: 5,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => const SignupScreen(),
                                  ));
                                },
                                child: const Text(
                                  'SIGN UP',
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 45, 60, 193),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ))
          ],
        ),
      ),
    );
  }
}
