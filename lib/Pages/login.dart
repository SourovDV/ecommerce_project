import 'package:ecommerce_project/Controller/loginController.dart';
import 'package:ecommerce_project/Route/router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class loginPage extends StatelessWidget {
   loginPage({super.key});

  final saveController = LoginController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Form(
              key: saveController.formkey,
                child:Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Login",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                    TextFormField(
                      controller: saveController.emailcontroller,
                      decoration: InputDecoration(
                        label: Text("Email"),
                        hintText: "Enter your email",
                        prefixIcon: Icon(Icons.email),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12), // কোণ গোলাকার
                          borderSide: BorderSide(// বর্ডারের রং
                            width: 5,           // বর্ডারের মোটা
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12), // কোণ গোলাকার
                          borderSide: BorderSide(
                            color: Colors.grey, // বর্ডারের রং
                            width: 2.5,           // বর্ডারের মোটা
                          ),
                        ),
                      ),
                      validator: (value){
                        if(value==null || value.isEmpty){
                          return "Email must be required";
                        }
                      },
                    ),
                    SizedBox(height: 15,),
                    TextFormField(
                      controller: saveController.passwordcontroller,
                      validator: (value){
                        if(value==null || value.isEmpty){
                          return "Password must be required";
                        }
                      },
                      decoration: InputDecoration(
                        label: Text("Password"),
                        hintText: "Enter your password",
                        prefixIcon: Icon(Icons.password),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12), // কোণ গোলাকার
                          borderSide: BorderSide(// বর্ডারের রং
                            width: 5,           // বর্ডারের মোটা
                          ),
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12), // কোণ গোলাকার
                          borderSide: BorderSide(
                            color: Colors.grey, // বর্ডারের রং
                            width: 2.5,           // বর্ডারের মোটা
                          ),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      obscureText: true,

                    ),
                    SizedBox(height: 15,),
                    //login button
                    ElevatedButton(onPressed:(){
                      saveController.conditionController(context);
                      context.go(AppRouter.home);
                    }, child:Text("Login",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500,),))
                  ],
                ) ),
          )
        ],
      ),
    );
  }
}
