import 'package:flutter/material.dart';

class Searchpage extends StatelessWidget {

  const Searchpage({super.key});

  @override
  Widget build(BuildContext context) {
    return  ListView(
        padding: EdgeInsets.all(16),
        children: [
    ListTile(
    leading: Icon(Icons.search,color: Colors.green,),
    title: Text("الباحث",style: TextStyle(fontWeight: FontWeight.bold),),
    subtitle: Text("انقر للبحث عن عنصر"),
    onTap: () {},
    ),

    ListTile(
    leading: Icon(Icons.star,color: Colors.green,),
    title: Text("المميزة بنجمة",style: TextStyle(fontWeight: FontWeight.bold),),
    subtitle: Text("انقر لرؤية الرسائل المميزة بنجمة"),
    onTap: () {},
    ),

    ListTile(
    leading: Icon(Icons.person,color: Colors.green,),
    title: Text("جهات اتصالك",style: TextStyle(fontWeight: FontWeight.bold),),
    subtitle: Text("انقر لرؤية جات اتصالك"),
    onTap: () {},
    ),

    ListTile(
    leading: Icon(Icons.settings,color: Colors.green,),
    title: Text("الاعدادات",style: TextStyle(fontWeight: FontWeight.bold),),
    subtitle: Text("انقر للذهاب الى الاعدادات"),
    onTap: () {},

    ),

  ]
      );

  }
}
