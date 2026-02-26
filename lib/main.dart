import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:kablu_chat/chat/message_page.dart';
import 'package:kablu_chat/firebase_options.dart';
import 'package:kablu_chat/myscaffold.dart';



void main() async {

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);


  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyScaffold(),

      routes: {MessagePage.id: (_) => MessagePage()},
      
      
    );
  }
}

