import 'package:flutter/material.dart';
import 'package:todos/pages/AddTodoPage.dart';
import 'package:todos/pages/EditTodoPage.dart';
import 'package:todos/pages/HomePage.dart';
import 'package:todos/pages/ViewTodoDetailPage.dart';
import './pages/utils/routes.dart';

void main() {
  runApp(const Todos());
}

class Todos extends StatelessWidget {
  const Todos({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: MyRoutes.homeRoute,
      routes: {
        "/" : (context) => HomePage(),
        MyRoutes.addTodoRoute : (context)=> AddTodoPage(),
        MyRoutes.editTodoRoute : (context)=> EditTodoPage(),
        MyRoutes.viewTodoDetails : (context) => ViewTodoDetailPage()
      },
    );
  }
}
