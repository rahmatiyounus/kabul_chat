import 'package:flutter/material.dart';
import 'package:kablu_chat/chat/chat_screan.dart';
import 'package:kablu_chat/chat/contact_screan.dart';
import 'package:kablu_chat/chat/profile_screan.dart';
import 'package:kablu_chat/chat/setting_screan.dart';

class MyScaffold extends StatefulWidget {
  const MyScaffold({super.key});

  @override
  State<MyScaffold> createState() => _MyScaffoldState();
}

class _MyScaffoldState extends State<MyScaffold> {
  int curantpage = 0;
  Widget _navBar() {
    return Container(
      height: 65,
      margin: EdgeInsets.only(left: 24, right: 24, bottom: 25),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 5,
            blurRadius: 15,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              setState(() {
                curantpage = 0;
              });
            },
            icon: Icon(
              color: (curantpage == 0)
                  ? Colors.orange
                  : Color.fromRGBO(40, 40, 40, 1),
              Icons.chat_rounded,
            ),
          ),
          Spacer(),
          IconButton(
            onPressed: () {
              setState(() {
                curantpage = 1;
              });
            },
            icon: Icon(
              size: 22,
              color: (curantpage == 1)
                  ? Colors.orange
                  : Color.fromRGBO(40, 40, 40, 1),
              Icons.contacts_rounded,
            ),
          ),
          Spacer(),
          IconButton(
            onPressed: () {
              setState(() {
                curantpage = 2;
              });
            },
            icon: Icon(
              color: (curantpage == 2)
                  ? Colors.orange
                  : Color.fromRGBO(40, 40, 40, 1),
              Icons.settings,
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  curantpage = 3;
                });
              },
              child: CircleAvatar(radius: 19, child: Text('R')),
            ),
          ),

          // IconButton(
          //   onPressed: () {
          //     setState(() {
          //       curantpage = 3;
          //     });
          //   },
          //   icon: Icon(
          //     color: (curantpage == 3)
          //         ? Colors.orange
          //         : Color.fromRGBO(40, 40, 40, 1),
          //     Icons.person,
          //   ),
          // ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          (curantpage == 0)
              ? ChatScrean()
              : (curantpage == 1)
              ? ContactScrean()
              : (curantpage == 2)
              ? SettingScrean()
              : (curantpage == 3)
              ? ProfileScrean()
              : ChatScrean(),

              
        curantpage == 0 ?    Positioned(
              bottom: 120,
              right: 24,
              child: FloatingActionButton(
                onPressed: () {},
                backgroundColor: Color.fromRGBO(255, 153, 0, 1),

                child: Icon(color: Colors.white, Icons.add),
              ),
            ): Container(),

          Align(alignment: AlignmentGeometry.bottomCenter, child: _navBar()),
        ],
      ),
    );
  }
}
