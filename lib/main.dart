import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({Key? Key}) :super(key: Key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
      appBar: AppBar(
        title: Text('home'),
        backgroundColor: Color.fromARGB(222, 12, 12, 68),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('القائمة',
              style: TextStyle(color: Colors.white, fontSize: 25)
              ),
              
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('الصفحة الرئيسية'),
              ),
              ListTile(
               leading: Icon(Icons.person),
               title: Text('حسابي'), 
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('الاعدادات'),
              ),
              ListTile(
                leading: Icon(Icons.logout),
                title: Text('تسجيل الخروج'),
              ),
          
            
          ],
        ),
      ),
      body: Center(
        child: Text('hello'),
      ),
    ) ,
    ) ;
    
    
  }
}