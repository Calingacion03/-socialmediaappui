import 'package:flutter/material.dart';
import '../models/chat_model.dart';

class ChatScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        title: Text("Direct", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: Icon(Icons.videocam_outlined), onPressed: () {}),
          IconButton(icon: Icon(Icons.add), onPressed: () {}),
        ],
      ),
      body: ListView.builder(
        itemCount: mockChats.length,
        itemBuilder: (context, index) {
          final chat = mockChats[index];
          return ListTile(
            leading: CircleAvatar(radius: 28, backgroundImage: NetworkImage(chat.profileImage)),
            title: Text(chat.name, style: TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text("${chat.lastMessage} • ${chat.time}"),
            trailing: Icon(Icons.camera_alt_outlined, color: Colors.grey),
            onTap: () {
              // Logic for opening a specific conversation goes here
            },
          );
        },
      ),
    );
  }
}