import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:income_expense/screens/loginScreen/login_screen.dart';

void gotoLogin(BuildContext context) async {
  await Future.delayed(Duration(seconds: 3));
  Navigator.of(context).pushReplacement(MaterialPageRoute(
    builder: (context) => ScreenLogin(),
  ));
}
