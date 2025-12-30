import 'dart:async';

import 'package:flutter/material.dart';
import 'package:netflixapp/view/screen/bottombar_screen.dart';

import 'package:netflixapp/view/screen/register_screen.dart';
import 'package:netflixapp/view/widget/app_text.dart';

import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkData();
  }

  Future<void> checkData() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    final bool isloggedin = pref.getBool('isloggedin') ?? false;
    await Future.delayed(Duration(seconds: 3));
    if (isloggedin) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => BottombabrScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => RegisterScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            AppText(name: 'NETFLIX', fontsize: 48, color: Colors.redAccent),
            SizedBox(height: 20),
            CircularProgressIndicator(color: Colors.redAccent, strokeWidth: 2),
          ],
        ),
      ),
    );
  }
}
