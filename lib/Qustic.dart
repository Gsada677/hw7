import 'package:flutter/material.dart';
import 'main.dart';
class QuestionnairePage extends StatefulWidget {
  const QuestionnairePage({super.key});
  @override
  State<QuestionnairePage> createState() => _QuestionnairePageState();
}
class _QuestionnairePageState extends State<QuestionnairePage> {
final formKey = GlobalKey<FormState>();
final namecontroller = TextEditingController();
 final agecontroller = TextEditingController();
final weigthcontroller = TextEditingController();
final hightcontroller = TextEditingController();
void dispose(){
  namecontroller.dispose();
  agecontroller.dispose();
  weigthcontroller.dispose();
  hightcontroller.dispose();
super.dispose();}
void submit(){
  if(formKey.currentState!.validate()){
      try{

  
    final age = int.parse(agecontroller.text);
    final weight = int.parse(weigthcontroller.text);
    final hight = int.parse(hightcontroller.text);


 if(age>=199){
  throw Exception('Age must be less than 200');
   
 }
 if(age<=0){
  throw Exception('Age must be greater than 0');
 }
 if(weight>=499){
  throw Exception('Weight must be less than 500');
 }
 if(weight<=0){
  throw Exception('Weight must be greater than 0');
 }
 if (hight>=299){
  throw Exception('Height must be less than 300');
 }
 if(hight<=0){
  throw Exception('Height must be greater than 0');
 }
 
 
 
  Navigator.push(context, MaterialPageRoute(builder: (_)=>ResultPage(age: agecontroller.text, weight: weigthcontroller.text,name: namecontroller.text,hight: hightcontroller.text,)));
  }catch(e){
    String errorMessage = 'Invalid input. Please enter valid numbers for age, weight, and height.';
  if (e is FormatException) {
    errorMessage = 'Please enter valid numbers for age, weight, and height.';
  } else if (e is Exception) {
    errorMessage = e.toString().replaceAll('Exception: ', '');
  }
  ScaffoldMessenger
      .of(context)
      .showSnackBar(SnackBar(content: Text(errorMessage)));
  }
  }
}
  @override
  Widget build(BuildContext context) {

   return Scaffold(appBar: AppBar(title: Text('Questionnaire'),centerTitle: true,),
   body: SingleChildScrollView(
    padding: EdgeInsets.all(16),
    child:Form(key: formKey,
    child: Column(
      children: [
buildTextField(controller: namecontroller, label: 'Name', validator: (value){
  if(value == null || value.isEmpty){
    return 'Please enter your name';
  }
  if(RegExp(r'^[a-zA-Z]+$').hasMatch(value)){
    return 'Only words';
  }
  return null;
}
),
buildTextField(controller: agecontroller, label: 'Age', keyboardType: TextInputType.number, validator: (value){
  if(value == null || value.isEmpty){
    return 'Please enter your age';
  }
    if(RegExp(r'^[a-zA-Z]+$').hasMatch(value)){
    return 'Only words';
  }
  return null;
}
),
buildTextField(controller: weigthcontroller, label: 'Weight', keyboardType: TextInputType.number, validator: (value){
  if(value == null || value.isEmpty){
    return 'Please enter your weight';
  }
  if(RegExp(r'^[a-zA-Z]+$').hasMatch(value)){
    return 'Only words';
  }
  return null;
}),
buildTextField(controller: hightcontroller, label: 'Height', keyboardType: TextInputType.number, validator: (value){
  if(value == null || value.isEmpty){
    return 'Please enter your height';
  }
  if(RegExp(r'^[a-zA-Z]+$').hasMatch(value)){
    return 'Only words';
  }
  return null;
}),
SizedBox(height: 200,),
SizedBox(
  width: double.infinity,
  child: ElevatedButton(onPressed: submit, child: Text('Submit')),

),
      ],
    ),)
   ),
   );
  
  }
  
 Widget buildTextField({
  required TextEditingController controller,
  
  required String label,
  String?hint,
  bool obscureText = false,
  TextInputType keyboardType = TextInputType.text,
  required String? Function(String?)validator,
 
  
 
 }
 ){
  return Padding(padding: EdgeInsets.only(bottom: 16),
  child: TextFormField(
    controller: controller,
    obscureText: obscureText,
    keyboardType: keyboardType,
    decoration: InputDecoration(
      labelText: label,
      hintText: hint,
      border: OutlineInputBorder(

      ),
    ),
    validator: validator,
  ),
  
  );
 
 }

 
}

  