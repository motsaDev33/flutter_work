import 'package:flutter/material.dart';
import 'home.dart';


class ProfilePage extends StatefulWidget {
  ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final TextEditingController input = TextEditingController();
  String result = "";



  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(" Contact",style: TextStyle(color: Colors.black),),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Stack(
            children: [
              Image.asset("img/bg.jpg",
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover),

            Center(
            child :Padding(
              padding: const EdgeInsets.all(20),
              child: ListView(

                children :[
                  SizedBox(height: 100),
                 ListTile(
                 leading: Icon(Icons.phone,color: Colors.red,),
                 title: Text('phone',style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                 subtitle: Text(' 77594210',style: TextStyle(fontSize: 15),),
                 ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.email,color: Colors.red,),
                    title: Text('gmail',style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                    subtitle: Text(' dic123@gmail.com'),
                  ) ,
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.share,color: Colors.red,),
                    title: Text('share',style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                    subtitle: Text(' shaer it with your friends'),
                  ) ,
                ]
               )
            ))
            ],
            ),
        );
    }
}