import 'package:flutter/material.dart';
import 'Qustic.dart';
void main() =>
  runApp(MyApp());
  class MyApp extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      return MaterialApp(
      
      debugShowCheckedModeBanner: false,
      home: QuestionnairePage(),


      );
    }
  }


class ResultPage extends StatelessWidget{
  final String name;
  final String age;
  final String weight;
  final String hight;
  const ResultPage({super.key, required this.name, 
  required this.age,
   required this.weight,
    required this.hight});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('Result'),),
    body: Padding(padding: EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Name: $name', style: TextStyle(fontSize: 18),),
        SizedBox(height: 8,),
        Text('Age: $age', style: TextStyle(fontSize: 18),),
        SizedBox(height: 8,),
        Text('Weight: $weight', style: TextStyle(fontSize: 18),),
        SizedBox(height: 8,),
        Text('Height: $hight', style: TextStyle(fontSize: 18),),
      ],
    ),),);
  }
}