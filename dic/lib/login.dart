import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home.dart';


class LoginPage extends StatelessWidget{
  final TextEditingController nameController = TextEditingController();

  LoginPage({super.key});

  void saveUser(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String username = nameController.text.trim();

    if (username.isEmpty) return;

    await prefs.setString("username", username);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomePage(username: username)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                "DICTIONART APP",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
             TextField(

               controller: nameController,
               decoration: InputDecoration(
                   hintText: " user name",
                   labelText: '   write here',
                   prefixIcon: Icon(Icons.person),
                   filled: true,
                   fillColor: Colors.grey[100],
                   enabledBorder: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(25),
                     borderSide: BorderSide(color: Colors.grey.shade300),
                   ),
                   focusedBorder: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(25),
                       borderSide: BorderSide(color: Colors.blue, width: 2),
                       ),
                  ),

                ),

              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => saveUser(context),
                style: ElevatedButton.styleFrom(minimumSize: Size(200, 40)
                    ,side: BorderSide(color: Colors.blue,width: 2)),
                child: Text("log in",),
              ),
           ]
          ),
        ),
      ),
    ],
    )
    );
  }
}
