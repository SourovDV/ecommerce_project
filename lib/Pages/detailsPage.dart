import 'package:flutter/material.dart';

class detailsPage extends StatelessWidget {
  const detailsPage({super.key, required this.name, required this.image, required this.price});

  final String name;
  final String image;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Image.asset(image,fit: BoxFit.cover, width: double.infinity, // full width নেবে
                  height: 250,),
            ),
            Text(name,style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
            Text(name,style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),)


          ],
        ),
    );
  }
}
