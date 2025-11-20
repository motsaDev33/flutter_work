import 'package:flutter/material.dart';
import 'towpage.dart';

class Homepage extends StatefulWidget{
  Homepage({super.key});

  @override
  State<Homepage> createState() =>  _HomepageState();
}

class _HomepageState extends State<Homepage>{
  TextEditingController _controller =TextEditingController();
  TextEditingController _controller2 =TextEditingController();
  //هنا الدوال حق الازرار
  void _navgit(){
    Navigator.push(context, MaterialPageRoute(builder:( context) => towpage(
      name: _controller.text,
    )));
  }


  @override
  Widget build(BuildContext context){

    return Scaffold(
      appBar: AppBar(title: Text('home'),),
      body: Center(
        child: Column(
          children: [

            TextField(
              controller: _controller,
              decoration: InputDecoration(
                  labelText: 'Enter the name',
                labelStyle: TextStyle(color: Colors.blue)
              ),
            ),

            TextField(
              controller: _controller2,
              decoration: InputDecoration(
                  labelText: ' name',
                  labelStyle: TextStyle(color: Colors.blue)

              ),
            ),
            ElevatedButton(onPressed: (){
              setState(() {
                _controller2.text=_controller.text;//اجعل النص اللي في 1 يظهر في 2
              });
            },child: Text('submit')),

            ElevatedButton(onPressed: (){
              setState(() {
                _navgit();
              });
            },child: Text('navgit')),
          ],
        ),
      ),
    );
  }
}
