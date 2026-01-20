import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int CountA = 0;
  int CountB = 0;
  int CountC = 0;
  String tap = "None";
  void updateTap() {
    if (CountA > CountB && CountA > CountC) {
      tap = "Button A";
    } else if (CountB > CountC && CountB > CountA) {
      tap = "Button B";
    } else if (CountC > CountA && CountC > CountB) {
      tap = "Button C";
    } else{
      tap= "tie";
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blueGrey,
        appBar: AppBar(title: Text('Appbar')),
        body: Container(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(padding: EdgeInsets.only(top: 50)),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      CountA++;
                      updateTap();
                    });
                  },

                  //BUTTON A
                  child: Text('Button A'),
                ),
                SizedBox(height: 10),
                Text(
                  'Count is Increased as $CountA',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      CountB++;
                      updateTap();
                    });
                  },

                  //BUTTON B
                  child: Text('Button B'),
                ),
                SizedBox(height: 10),
                Text(
                  'Count is Increases as $CountB',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                SizedBox(height: 30),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      CountC++;
                      updateTap();
                    });
                  },

                  //BUTTON C
                  child: Container(
                    height: 50,
                    width: 150,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: Colors.white,width: 2)
                    ),
                    child: Text(
                      'Button C',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Count is Increases as $CountC',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                SizedBox(height: 30),
                Text(
                  'Highest Tap Count in : $tap',
                  style: TextStyle( fontSize: 15),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
