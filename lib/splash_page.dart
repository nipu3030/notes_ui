import 'dart:async';

import 'package:flutter/material.dart';
import 'package:notes_ui/app_routes.dart';

class SplashPage extends StatelessWidget{

  @override
  Widget build(context){

    Timer(Duration(seconds: 4),(){
      Navigator.pushReplacementNamed(context, AppRoutes.ROUTE_HOME);
    });

    return Scaffold(
      backgroundColor: Colors.redAccent,
      body: Center(
        child: Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            color: Color(0xffffffff),
            shape: BoxShape.circle
          ),
          child: Center(child: FlutterLogo(size: 50,)),
        ),
      ),
    );
  }
}