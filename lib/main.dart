import 'package:flutter/material.dart';

void main() {
  runApp(PointsCounter());
}

class PointsCounter extends StatefulWidget {
 const PointsCounter({super.key});

  @override
  State<PointsCounter> createState() => _PointsCounterState();
}

class _PointsCounterState extends State<PointsCounter> {
  int teamAPoint = 0;

  int teamBPoint = 0;

  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text("Points Counter"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                height: 500,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text('Team A',
                    style: TextStyle(
                      fontSize: 32,
                    ),
                    ),
                    Text('$teamAPoint',
                    style: TextStyle(
                      fontSize: 120,
                    ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(140, 50),
                      ),
                      onPressed: (){
                        setState(() {
                          teamAPoint++;
                        });
                      },
                       child: Text(
                        "Add 1 Point",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                        ),
                        ),
                       ),
                       
                        ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(140, 50),
                      ),
                      onPressed: (){
                        setState(() {
                          teamAPoint+=2;
                        });
                      },
                       child: Text(
                        "Add 2 Point",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                        ),
                        ),
                       ),
                      
                        ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(140, 50),
                      ),
                      onPressed: (){
                        setState(() {
                          teamAPoint+=3;
                        });
                      },
                       child: Text(
                        "Add 3 Point",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                        ),
                        ),
                       ),
                      
                  ],
                ),
              ),
                SizedBox(
                  height: 500,
                  child: VerticalDivider(
                    color: Colors.grey,
                    thickness: 1,
                    indent: 25,
                    endIndent: 16,
                  ),
                ),
                SizedBox(
                  height: 500,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text('Team B',
                    style: TextStyle(
                      fontSize: 32,
                    ),
                    ),
                    Text('$teamBPoint',
                    style: TextStyle(
                      fontSize: 120,
                    ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(140, 50),
                      ),
                      onPressed: (){
                        setState(() {
                          teamBPoint++;
                        });
                      },
                       child: Text(
                        "Add 1 Point",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                        ),
                        ),
                       ),
                      
                        ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(140, 50),
                      ),
                      onPressed: (){
                        setState(() {
                          teamBPoint+=2;
                        });
                      },
                       child: Text(
                        "Add 2 Point",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                        ),
                        ),
                       ),
                      
                        ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(140, 50),
                      ),
                      onPressed: (){
                         setState(() {
                          teamBPoint+=3;
                        });
                      },
                       child: Text(
                        "Add 3 Point",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                        ),
                        ),
                       ),
                       
                  ],
                                ),
                ),
            ],
          ),
         ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      minimumSize: Size(140, 50),
                    ),
                    onPressed: (){
                      setState(() {
                        teamAPoint = 0;
                        teamBPoint = 0;
                      });
                    },
                     child: Text(
                      "Reset",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                      ),
                      ),
                     ),
        ],
      ),
    ),
   );
  }
}