import 'package:flutter/material.dart';

import 'Secandpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepOrange,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/':(context)=> Homepage(),
      },
    );
  }
}

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  TextEditingController _controller1 =TextEditingController();
  TextEditingController _controller2 =TextEditingController();
  void _login(){
    setState(() {
      _controller2.text=_controller1.text;
    });
  }

  void _Nav2(){
    Navigator.push(context,
        MaterialPageRoute(builder: (context)=>Secandpage(
          name: _controller1.text,
        )));
  }
  void _Nav3(){
    Navigator.push(context,
        MaterialPageRoute(builder: (context)=>Scad2(
          name: _controller1.text,
        )));
  }

  void _Nav(){
    Navigator.pushNamed(context, "/Secandpage");
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
        backgroundColor: Colors.purple[700],
        foregroundColor: Colors.white,
        elevation: 8,
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue[50]!, Colors.purple[50]!],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 20,),
            TextField(
              controller: _controller1,
              decoration: InputDecoration(
                labelText: 'Enter the name',
                labelStyle: TextStyle(color: Colors.deepPurple),
                hintText: 'Ali',
                hintStyle: TextStyle(color: Colors.grey[600]),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(color: Colors.deepPurple),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(color: Colors.deepOrange, width: 2),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            SizedBox(height: 20,),
            TextField(
              controller: _controller2,
              decoration: InputDecoration(
                labelText: 'the name',
                labelStyle: TextStyle(color: Colors.deepPurple),
                hintText: 'Ali',
                hintStyle: TextStyle(color: Colors.grey[600]),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide(color: Colors.deepPurple),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              readOnly: true,
            ),
            SizedBox(height: 20,),
            ElevatedButton(
              onPressed: _login,
              child: Text("Submit", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 10,),
            ElevatedButton(
              onPressed:_Nav2,
              child: Text('Navigator', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}