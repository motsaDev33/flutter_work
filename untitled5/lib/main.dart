import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('CV',textAlign: TextAlign.center),
        ),
        body: SingleChildScrollView(
        child: Column(

          children: [
            Container(
              width:double.infinity,
              color: Colors.purple[200],
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: Image.asset('img/m.jpg').image,
                  ),
                  Text('Motyah Alamri'),
                  Text('Devloper')
                ],
              ),
            ),
            Divider(),

            Container(
              color: Colors.blueGrey[200],
              width:double.infinity ,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('email: '),
                      Text('motsal82@gmail.com     ')
                    ],
                  ),
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('location: '),
                      Text('Hadhramout_syuin     ')
                    ],
                  ),
                ],
              ),
            ),
            Divider(),

            Container(
              color: Colors.orange[100],
              width:double.infinity ,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Instegram: '),
                      Text('moon2023     ')
                    ],
                  ),
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(' phone: '),
                      Text('667543128     ')
                    ],
                  ),
                ],
              ),
            ),
            Divider(),
            Container(
              color: Colors.green[200],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Skils',textAlign: TextAlign.center),
                  Divider(),
                  Text('1- proficiency in multiple programming languages like C+,Fluuter and java'),
                  Text('2- Competence in web devlopment languages like HTML,CSS'),
                  Text('3- Knowledge in composing the voice for  holy quran'),
                  Text('the art of elocution'),

                ],
              ),
            ),

            Divider(),
            Container(
              color: Colors.red[100],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Qualification',textAlign: TextAlign.center),
                  Divider(),
                  Text('1- Expertise in WordPress devlopment and PHPprogramming'),
                  Text('2- proficincy in Microsoft office like exel'),
                  Text('3- Backgammon'),
                  Divider(),


                ],
              ),
            )


          ],
        ),
      ),
    )
    );
  }
}
