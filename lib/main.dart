import 'package:flutter/material.dart';

void main(){
  runApp(myapp());
}

class myapp extends StatefulWidget {
  const myapp({super.key});


  @override
  State<myapp> createState() => _myappState();
}

class _myappState extends State<myapp> {

  TextEditingController emailcontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();

   String message="";

   void dispose(){
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
   }
   void login(){
    String email=emailcontroller.text;
    String Password=passwordcontroller.text;

    if(email.isEmpty||Password.isEmpty){
      setState(() {
        message="please enter the email and password";
      });
      } 
      else {
        setState(() {
           message="Login Successfull";
      });
       
    }
   
  }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
    home: Scaffold(backgroundColor: Colors.white,
    appBar: AppBar(backgroundColor: Colors.white,
    title: Text("Login",
    style: TextStyle(color:Colors.black,
    fontSize: 28,
    fontWeight: FontWeight.bold),),),
      body: Padding(padding: EdgeInsets.all(20),
       child: Column(mainAxisAlignment: MainAxisAlignment.center,
       children: [TextField(
        controller: emailcontroller,
        decoration: InputDecoration(labelText: "Email",
        labelStyle: TextStyle(color: Colors.black,
        fontSize: 20,fontWeight:FontWeight.w300),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),),
        SizedBox(height: 20),
        TextField(
        controller: passwordcontroller,
        decoration: InputDecoration(labelText: "Password", 
        labelStyle: TextStyle(color: Colors.black,
        fontSize: 20,fontWeight:FontWeight.w300),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),),
        SizedBox(height: 25),
        SizedBox(width: double.infinity,height: 50,
        child:ElevatedButton(onPressed: login, 
        child: Text("Login")),),
        SizedBox(height: 20,),
        Text(message,style: TextStyle(color: Colors.black,fontSize: 20),)

         ],
        )
       ),
      ),
    );
  }
}