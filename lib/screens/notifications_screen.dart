import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _notificationItem("Monkey D. Luffy liked your post about meat.", "2m ago", Icons.thumb_up, const Color(0xFFF47521), "assets/img/profile_luffy.jpg", isUnread: true),
        _notificationItem("Naruto Uzumaki mentioned you: 'Im going to be Hokage!!'", "1h ago", Icons.comment, Colors.greenAccent, "assets/img/profile_naruto.jpg", isUnread: true),
        _notificationItem("Hinata Shouyou sent a friend request.", "3h ago", Icons.person_add, Colors.purpleAccent, "assets/img/profile_hinata.jpg", isUnread: false),
      ],
    );
  }

  Widget _notificationItem(String text, String time, IconData icon, Color iconColor, String imagePath, {bool isUnread = false}) {
    return Container(
      color: isUnread ? const Color(0xFFF47521).withOpacity(0.1) : Colors.transparent,
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(radius: 25, backgroundImage: AssetImage(imagePath)),
            title: Text(text, style: TextStyle(fontWeight: isUnread ? FontWeight.bold : FontWeight.normal, fontSize: 14)),
            subtitle: Text(time, style: TextStyle(color: isUnread ? const Color(0xFFF47521) : Colors.grey)),
            trailing: const Icon(Icons.more_horiz, color: Colors.grey),
          ),
          const Divider(height: 1, thickness: 0.2, color: Colors.grey, indent: 70),
        ],
      ),
    );
  }
}