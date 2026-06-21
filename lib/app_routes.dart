
import 'package:flutter/material.dart';
import 'package:notes_ui/content_page.dart';
import 'package:notes_ui/editing_page.dart';
import 'package:notes_ui/home_page.dart';
import 'package:notes_ui/search_page.dart';
import 'package:notes_ui/splash_page.dart';

class AppRoutes{


  static const String ROUTE_HOME = '/';
  static const String ROUTE_EDIT = '/editing';
  static const String ROUTE_CONTENT = '/content';
  static const String ROUTE_SEARCH = '/search';
  static const String ROUTE_SPLASH = '/splash';


  static Map<String, WidgetBuilder> mRoutes = {
    ROUTE_HOME : (_) => HomePage(),
    ROUTE_EDIT : (_) => EditingPage(isUpdate: true,),
    ROUTE_CONTENT : (_) => ContentPage(),
    ROUTE_SEARCH  : (_) => SearchPage(),
    ROUTE_SPLASH : (_) => SplashPage()
  };







}

