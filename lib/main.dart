import 'package:ecommerce_project/Pages/login.dart';
import 'package:ecommerce_project/Route/router.dart';
import 'package:ecommerce_project/Route/routerPage.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: RouterPage().router,
    );
  }
}
