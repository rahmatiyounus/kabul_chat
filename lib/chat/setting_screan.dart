import 'package:flutter/material.dart';

class SettingScrean extends StatefulWidget {
  const SettingScrean({super.key});

  @override
  State<SettingScrean> createState() => _SettingScreanState();
}

class _SettingScreanState extends State<SettingScrean> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Setting screan'),
      ),
    );
  }
}