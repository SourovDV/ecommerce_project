import 'package:ecommerce_project/Route/router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class initialRoute extends StatefulWidget {
  const initialRoute({super.key, required this.child});
  final Widget child;

  @override
  State<initialRoute> createState() => _initialRouteState();
}
class _initialRouteState extends State<initialRoute> {

   int currentIndex = 0;

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:widget.child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
          onDestinationSelected: (index){
           setState(() {
              currentIndex=index;
           });
           switch(index){
             case 0:
               context.go(AppRouter.home);
               break;
             case 1:
               context.go(AppRouter.details);
               break;
             case 2:
               context.go(AppRouter.description);
               break;
             case 3:
               context.go(AppRouter.profile);
               break;
             default :
               context.go(AppRouter.home);
           }
          },
          destinations: [
        NavigationDestination(icon: Icon(Icons.home), label:""),
        NavigationDestination(icon: Icon(Icons.description), label:""),
        NavigationDestination(icon: Icon(Icons.account_balance), label:""),
        NavigationDestination(icon: Icon(Icons.person), label:""),
      ]),
    );
  }
}
