import 'package:ecommerce_project/Pages/description.dart';
import 'package:ecommerce_project/Pages/detailsPage.dart';
import 'package:ecommerce_project/Pages/homePage.dart';
import 'package:ecommerce_project/Pages/login.dart';
import 'package:ecommerce_project/Pages/profile.dart';
import 'package:ecommerce_project/Route/router.dart';
import 'package:ecommerce_project/ShallRouter/initialRoute.dart';
import 'package:go_router/go_router.dart';

class RouterPage{
     final GoRouter router = GoRouter(
         routes:[
             ShellRoute(
               builder:(context,state,widget)=>initialRoute(child: widget),
                 routes: [
               GoRoute(
                 path:AppRouter.login,
                 name: AppRouter.login,
                 builder: (context,state)=> loginPage(),
               ),
               GoRoute(
                   path: AppRouter.home,
                   name: AppRouter.home,
                   builder: (context,state)=> homePage()
               ),
               GoRoute(
                 path: AppRouter.details, name: AppRouter.details,
                 builder: (context,state){
                   final name = state.uri.queryParameters["name"] ?? "no title";
                   final image = state.uri.queryParameters["image"]??"no image";
                   final price = state.uri.queryParameters["price"] ?? "no price";

                   return detailsPage(name: name,image: image,price: price,);
                 }
               ),
               GoRoute(
                 path: AppRouter.description,
                name: AppRouter.description,
                 builder: (context,state)=>const descripton(),
               ),
                   GoRoute(
                     path: AppRouter.profile,
                     name: AppRouter.profile,
                     builder: (context,state)=>const profilePage(),
                   )

                 ])
         ]
     );
}