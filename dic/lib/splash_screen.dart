
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login.dart';
import 'home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String username = "";

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  void _checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 5));

    final SharedPreferences prefs = await SharedPreferences.getInstance();

    username = prefs.getString('username') ?? "";

    Widget nextScreen;
    if (username.isNotEmpty) {
      nextScreen = HomePage(username: username);
    } else {
      nextScreen = LoginPage();
    }

    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => nextScreen),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "img/bg.jpg",
            fit: BoxFit.cover,
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children:  [
                CircularProgressIndicator(),
                SizedBox(height: 20),
                Text("Loading..."),
              ],
            ),
          ),
        ],
      ),
    );
  }
}