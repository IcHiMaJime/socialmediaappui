import 'package:flutter/material.dart';

class MessagesScreen extends StatelessWidget {
  // Nagdagdag tayo ng 'image' key para sa iyong assets
  final List<Map<String, String>> chats = [
    {
      "name": "Kakashi Hatake",
      "msg": "Don't forget the training at 5 AM. ⚡",
      "time": "9:41 AM",
      "image": "assets/img/profile_kakashi.jpg"
    },
    {
      "name": "Cat Burglar Nami",
      "msg": "Send me the treasure map! 💰",
      "time": "Yesterday",
      "image": "assets/img/profile_nami.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF141519),
      child: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: CircleAvatar(
                  radius: 28,
                  backgroundColor: const Color(0xFF23252B),
                  backgroundImage: AssetImage(chats[index]['image']!),
                ),
                title: Text(
                  chats[index]['name']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  chats[index]['msg']!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70),
                ),
                trailing: Text(
                  chats[index]['time']!,
                  style: const TextStyle(
                    color: Color(0xFFF47521), // Crunchyroll Orange for time
                    fontSize: 12,
                  ),
                ),
                onTap: () {
                  // Dito ilalagay ang chat room logic
                },
              ),
              // Subtle divider para sa modern look
              const Divider(
                height: 1,
                thickness: 0.2,
                color: Colors.grey,
                indent: 85,
              ),
            ],
          );
        },
      ),
    );
  }
}