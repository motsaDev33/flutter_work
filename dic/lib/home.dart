import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login.dart';
import 'translator.dart';
import 'profile.dart';

class HomePage extends StatelessWidget {
  final String username;

  const HomePage({super.key, required this.username});

  void logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove("username");

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text("Home"),backgroundColor: Colors.transparent,elevation: 0,),
      body: Stack(
        fit: StackFit.expand,
        children :[
        Image.asset(
        "img/bg.jpg",
        fit: BoxFit.cover,
      ),
        Center(
          child :Padding(
            padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Hello $username",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder:(context) =>TranslatorPage()));
              },
              style: ElevatedButton.styleFrom(minimumSize: Size(200, 40)
                  ,side: BorderSide(color: Colors.blue,width: 2)),

              child: Text("Translator"),
            ),

            SizedBox(height: 30),
            ElevatedButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder:(context) =>ProfilePage()));
              },
              style: ElevatedButton.styleFrom(minimumSize: Size(200, 40)
                  ,side: BorderSide(color: Colors.blue,width: 2)),
              child: Text(" Communicate"),),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () => logout(context),
                style: ElevatedButton.styleFrom(minimumSize: Size(200, 40)
                    ,side: BorderSide(color: Colors.blue,width: 2)),
              child: Text("Log out"),
            ),
          ],
        ),
      ),
    )
        ]
    )
    );
  }
}
