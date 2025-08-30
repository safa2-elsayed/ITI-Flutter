import 'package:flutter/material.dart';
DateTime now=DateTime.now();

const List<String> monthNames = [
  "January", "February", "March", "April",
  "May", "June", "July", "August",
  "September", "October", "November", "December"
];
String formattedDate = '${monthNames[now.month - 1]} ';
class  Posts extends StatelessWidget{
const Posts({super.key});

@override
Widget build(BuildContext context){
return Scaffold(
    body: SafeArea(
      child: Container(
        padding:EdgeInsets.all(20),
        width: double.infinity,
        color: Color(0xff242526),
        child: Column(
        children: [
          Row(
            textDirection: TextDirection.rtl,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius : 40,
                backgroundImage:AssetImage("assets/images/me.jpg")  ,
              ),
              Column(children: [
              const  Text(
                    "Safaa Elsayed ",
                     style: TextStyle(color: Colors.white , fontSize: 30),
                ),
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                  Icon(Icons.wordpress , color:Colors.white70 , size: 25,),
                    SizedBox(width:20),
                    Text(
                      " ${formattedDate} ${now.day}",
                        style: TextStyle(color: Colors.white70, fontSize: 25),
                    ),
                  ],
                )
              ],),
              Spacer(),
              Icon(Icons.more_horiz,color:Colors.white , size: 40,),
            ],
          ),
          const SizedBox(height:20),
          Row(
            textDirection: TextDirection.ltr,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Happy Birthday ",
              style: TextStyle(color:Colors.white ,fontSize: 30),),
            ],
          ),
          const SizedBox(height:20),
          /*Container(
            height:400 , width : double.infinity,
            decoration: BoxDecoration(borderRadius:BorderRadius.circular(20)),
            child:Image(image: AssetImage("assets/images/post.jpg"),)
          ),*/
          Padding(
            padding: const  EdgeInsets.symmetric(horizontal: 10 , vertical: 10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset("assets/images/post.jpg"),
            ),
          ),
          const SizedBox(height:15),
          Row(
            textDirection: TextDirection.rtl,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Text("asmaa",
            style: TextStyle(color:Colors.white, fontSize:25)
            ),
             Spacer(),
              Text("comments 10",
                  style: TextStyle(color:Colors.white, fontSize:25))
          ],),
          const SizedBox(height:15),
          const Divider(color: Colors.white,thickness: 5,indent: 5,endIndent: 0,),
          //Container(width: double.infinity,color: Colors.white,height: .5,),
          const  Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.adobe_rounded , color: Colors.white,size: 25,),
              Icon(Icons.adobe_rounded , color: Colors.white,size: 25,),
              Icon(Icons.adobe_rounded , color: Colors.white,size: 25,),
            ],
          ),

        ],
    )))
);
}
}