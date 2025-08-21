import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: firstScreen(),
    );
  }
}


class firstScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Counter App" ),
        backgroundColor: Colors.yellowAccent,
      ),
      body: Center(
      child : Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage('https://www.alleycat.org/wp-content/uploads/2019/03/FELV-cat.jpg'),
          ),
          SizedBox(height: 10),
          Icon(Icons.message , color: Colors.red, size: 50,),
          SizedBox(height: 10),
          Text("Iam learning Flutter" , style: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold),),
          SizedBox(height: 10),
          Icon(Icons.star , color: Colors.grey, size: 50,),
          SizedBox(height: 10),

          Container(
            height: 100,
            width: 100,
            color: Colors.red,
            child: Center(child: Text("Red"),),
          ),
          SizedBox(height: 10),
          Container(
            height: 100,
            width: 100,
            color: Colors.green,
            child: Center(child: Text("Green"),),
          ),
          SizedBox(height: 10),
          Container(
            height: 100,
            width: 100,
            color: Colors.blue,
            child: Center(child: Text("Blue"),),
          ),
          SizedBox(height: 10),

          Row(
           mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
            height: 100,
            width: 100,
            color: Colors.yellow,
            child: Center(child: Text("Yellow"),)
              ),
              SizedBox(width: 10),
              Container(
                  height: 100,
                  width: 100,
                  color: Colors.blue,
                  child: Center(child: Text("Blue"),)
              )
            ],
          ),

          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                  height: 100,
                  width: 100,
                  color: Colors.black,
                  child: Text("black" , style: TextStyle(color: Colors.white),)
              ),

              Container(
                  height: 65,
                  width: 65,
                  color: Colors.blue,
                  child:  Text("blue" , style: TextStyle(color: Colors.white))
              ),

              Container(
                  height: 30,
                  width: 40,
                  color: Colors.green,
                  child: Text("green" , style: TextStyle(color: Colors.white)),
              )
            ],
          )
        ],
      ) ,

      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
