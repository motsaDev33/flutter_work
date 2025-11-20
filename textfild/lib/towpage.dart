
import 'package:flutter/material.dart';
class towpage  extends StatelessWidget { 
  final String name;
  //نكتب stless ثم انتر ثم نحذف كونست اللي بعد ريترن
  const towpage ({super.key,required this.name});
  

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('towpage'),),
      body:Column(
        children: [
          Text('welcom in towpage'),
          Text(name)
        ],
      )
    );
  }
}
