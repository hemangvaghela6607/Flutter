import 'package:flutter/material.dart';
import 'package:flutter_projects/FirstPage.dart';
import 'package:flutter_projects/lab-13/pro-2.dart';

import 'lab-10/pro-1.dart';
import 'lab-10/pro-2.dart';
import 'lab-11/pro-1.dart';
import 'lab-11/pro-2.dart';
import 'lab-12/pro-1.dart';
import 'lab-12/pro-2.dart';
import 'lab-13/pro-1.dart';
import 'lab-14/pro-1.dart';
import 'lab-14/pro-2.dart';
import 'lab-15/pro-1.dart';
import 'lab-15/pro-2.dart';
import 'lab-16/pro-1.dart';
import 'lab-16/pro-2.dart';
import 'lab-17/studentRegisterFrom.dart';
import 'lab-23/lazyloding.dart';
import 'lab-24/EntryScreen.dart';
import 'lab-25/country.dart';
import 'lab-26/ProductList.dart';
import 'lab-27/news.dart';
import 'lab-28/pro-1.dart';
import 'lab-29/movie.dart';
import 'lab-30/food.dart';
import 'lab-4/pro-4.dart';
import 'lab-9/pro-2.dart';
import 'lab-9/pro1.dart';
import 'lab-18/loginpage.dart';
import 'lab-21/pro-1.dart';
import 'lab-21/pro-3.dart';
import 'lab-22/api-1.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:equal(),
    );
  }
}

