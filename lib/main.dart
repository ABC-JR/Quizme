import 'package:flutter/material.dart';
import 'package:interatice_quiz/Storage.dart';


import 'package:interatice_quiz/presentation/splashscreen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Storage().init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});
  var storage = Storage().storage;
  

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Splashscreen()
    );
  }
}
