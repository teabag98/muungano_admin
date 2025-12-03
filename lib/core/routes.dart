import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sacco_admin/core/platform/side_menu.dart';
import 'package:sacco_admin/core/utilities/colors.dart';
import 'package:sacco_admin/features/home/presentation/pages/BasePage.dart';
import 'package:sacco_admin/features/membership/presentation/pages/add_member.dart';
import 'package:sacco_admin/features/membership/presentation/pages/membership.dart';

final GlobalKey<NavigatorState> _key =
    GlobalKey<NavigatorState>();



//list of routes
final GoRouter router = 
GoRouter(
  initialLocation: "/membership",
  
        errorBuilder: (context, state) =>  ErrorWidget("Not Found"),

  routes: 
  [
    ShellRoute( 
      navigatorKey: _key,
      
      builder: (
      BuildContext context, GoRouterState state, Widget child) {
        return BasePageAdmin(selectedRoute: state.path.toString(),child: child,);
      },
            routes:routes
      
            
            )
        ]


)
 ;



 

 
final routes =      [
   
  GoRoute(
    path: '/membership',
    builder: (context, state) =>  Membership(),
  ),
  GoRoute(
    name: "add_member",
    path: '/add_member',
    builder: (context, state) =>  AddMember(),
  ),
   
    GoRoute(
    name: "loans",
    path: '/loans',
    builder: (context, state) =>              Scaffold(body: Center(child: Text("COMING SOON !!",style: TextStyle(color: AppColors.primary,fontSize: 30),),)),

  ),
    GoRoute(
    name: "savings",
    path: '/savings',
    builder: (context, state) =>              Scaffold(body: Center(child: Text("COMING SOON !!",style: TextStyle(color: AppColors.primary,fontSize: 30),),)),

  ),
    GoRoute(
    name: "transactions",
    path: '/transactions',
    builder: (context, state) =>              Scaffold(body: Center(child: Text("COMING SOON !!",style: TextStyle(color: AppColors.primary,fontSize: 30),),)),

  ),
];
