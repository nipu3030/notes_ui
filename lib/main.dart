import 'package:flutter/material.dart';
import 'package:notes_ui/app_routes.dart';
import 'package:notes_ui/db_helper.dart';
import 'package:notes_ui/note_provider.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => NoteProvider(dbHelper: DBHelper.getInstance()),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(context) {
    return MaterialApp(
      initialRoute: AppRoutes.ROUTE_SPLASH,
      routes: AppRoutes.mRoutes,
    );
  }
}

/*
 initialRoute: '/',
      routes: {
        '/' : (_)=> HomePage(),
        '/content' : (_) => ContentPage(),
        '/search' : (_) => SearchPage(),
        '/editing' : (_) => EditingPage()
      },
 */
