import 'package:flutter/material.dart';

class ContactScrean extends StatefulWidget {
  const ContactScrean({super.key});

  @override
  State<ContactScrean> createState() => _ContactScreanState();
}

class _ContactScreanState extends State<ContactScrean> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: TextField(
                  
            
                  decoration: InputDecoration(
                    labelText: 'search',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)
                    ),
                    
                  ),
            
                ),
        ),
      ),
    );
  }
}