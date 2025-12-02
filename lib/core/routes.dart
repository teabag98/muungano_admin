import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> _key =
    GlobalKey<NavigatorState>();



//list of routes
final router = 

ShellRoute( 
  navigatorKey: _key,
  builder: (
  BuildContext context, GoRouterState state, Widget child) {
    return Scaffold(
      appBar: AppBar(
        title: Text('App Shell')
      ),  
      body: Center(
        child: child,
      ),
    );
  },
        routes:routes
   
        
        );



 

 
final routes =      [
  GoRoute(
     path: '/',
    builder: (context, state) => Container(),
  ),
  GoRoute(
    path: '/Home',
    builder: (context, state) =>  Container(),
  ),
];
