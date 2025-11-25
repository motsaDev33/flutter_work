import 'package:flutter/material.dart';

import 'Homepage.dart';
import 'Searchpage.dart';
import 'Settingpage.dart';
import 'checboxpage.dart';

class Indexpage extends StatefulWidget {
  const Indexpage({super.key});

  @override
  State<Indexpage> createState() => _IndexpageState();
}

class _IndexpageState extends State<Indexpage> {
  int _bottomNavIndex=0;
  List<Widget> _pages=[
    Homepage(),
    Searchpage(),
    Settingpage(),
    checboxpage(),
  ];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text(_gettitle(_bottomNavIndex)),
        backgroundColor: Colors.green[800],
      ),
      body: IndexedStack(
        index:_bottomNavIndex ,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
          currentIndex:_bottomNavIndex ,
          onTap: (index){
            setState(() {
              _bottomNavIndex=index;
            });
          },
          selectedItemColor: Colors.green[800],
          unselectedItemColor:Colors.grey[800] ,
          items: [
            BottomNavigationBarItem(

                icon: Icon(Icons.home),
                label: 'الرئيسية'
            ),
            BottomNavigationBarItem(

                icon: Icon(Icons.search),
                label: 'البحث'
            ),
            BottomNavigationBarItem(

                icon: Icon(Icons.settings),
                label: 'الاعدادات'
            ),
            BottomNavigationBarItem(

                icon: Icon(Icons.change_circle),
                label: 'الحساب'
            ),

          ]),
    );
  }
  String _gettitle(int index){
    switch (index){
      case 0:
        return ' الصفحة الرئيسة';
      case 1:
        return ' صفحة البحث';
      case 2:
        return 'صفحة الاعدادات';
      case 3:
        return 'صفحة الحساب';

      default:
        return 'mm';
    }

  }
}
