import 'package:flutter/material.dart';
import 'package:kablu_chat/chat/message_page.dart';

class ChatScrean extends StatefulWidget {
  const ChatScrean({super.key});

  @override
  State<ChatScrean> createState() => _ChatScreanState();
}

class _ChatScreanState extends State<ChatScrean> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kabul Chat'),

        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Icon(Icons.lock_open),
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            
            SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: 440,
                    height: 46,
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Search Chat',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                    ),
                  ),
                  ListView.builder(
                    physics: ScrollPhysics(parent: null),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 65,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              Navigator.pushNamed(context, MessagePage.id);
                            });
                          },
                          child: ListTile(
                            leading: CircleAvatar(radius: 30, child: Text('R')),
                             
                            title: Text('Rahmati'),
                            subtitle: Text('I am proud of beeing muslim'),
                            trailing: Text('2026'),
                          ),
                        ),
                      );
                    },
                    itemCount: 5,
                  ),
               
                ],
              ),
            ),
            //    Positioned(
            //   bottom: 80,
            //   right: 24,
            //   child: FloatingActionButton(
            //     onPressed: () {},
            //     backgroundColor: Color.fromRGBO(255, 153, 0, 1),

            //     child: Icon(color: Colors.white, Icons.add),
            //   ),
            // ),

            
          ],
        ),
      ),
    );
  }
}
