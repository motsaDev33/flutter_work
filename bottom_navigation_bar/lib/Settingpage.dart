import 'package:flutter/material.dart';

class Settingpage extends StatelessWidget {
  const Settingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings,size: 30,color: Colors.grey,),
          SizedBox(height: 16,),
          Text('الاعدادات',style: TextStyle(fontSize: 24,color: Colors.grey),)
        ],
      ),
    );
  }
}

class kkk extends StatelessWidget {
  const kkk({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold();
  }
}
