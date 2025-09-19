import 'package:ecommerce_project/Route/router.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show ScaffoldMessenger, SnackBar;

class LoginController{
  final formkey = GlobalKey<FormState>();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();

  final reserveEmail = "sourov";
  final reservePassword ="700790";

  conditionController(context){
   if(formkey.currentState!.validate()){
     print("hellow");
    if(emailcontroller.text ==reserveEmail){
      print("hellow email");
    }else{
      return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("email is wrong")),
      );
    }
     if(passwordcontroller.text ==reservePassword){
       print("hellow password");
     }else{
       return ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(content: Text("Password is wrong")),
       );
     }
     ScaffoldMessenger.of(context).showSnackBar(
       SnackBar(content: Text("Login Successful ✅")),
     );
   }

  }
}