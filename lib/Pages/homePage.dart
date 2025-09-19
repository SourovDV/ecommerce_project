import 'package:ecommerce_project/Dummy%20Data/data.dart';
import 'package:ecommerce_project/ImagePath/imagePath.dart';
import 'package:ecommerce_project/Route/router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
class homePage extends StatelessWidget {
   homePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Homepage"),
          backgroundColor: Colors.grey.shade400,
        ),
      body:SafeArea(
        child: GridView.builder(
            gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
            itemCount: modelData.length,
            itemBuilder:(context,index){
            return Padding(
              padding: const EdgeInsets.only(left: 5,right: 5,top: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.shade300, // border color
                        width: 3,          // border width
                      ),
                      borderRadius: BorderRadius.circular(10), // কোণা গোল করতে চাইলে
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10), // image-ও গোল হবে
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: (){
                            context.goNamed(AppRouter.details,queryParameters: {
                              "image":"${modelData[index].imagepath}",
                              "name":"${modelData[index].title}",
                              "price":"${modelData[index].price}"
                            });
                          },
                          child: Image.asset(
                            modelData[index].imagepath,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Shoes: ${modelData[index].title}",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Price: ${modelData[index].price} Taka",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            );
            ;
            }
        ),
      ),

    );
  }
}
