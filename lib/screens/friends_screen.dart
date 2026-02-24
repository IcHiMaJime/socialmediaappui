import 'package:flutter/material.dart';

class FriendsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _friendRequestItem("Itachi Uchiha", "5 mutual friends", "assets/img/profile_itachi.jpg"),
        _friendRequestItem("Hinata Shouyou", "12 mutual friends", "assets/img/profile_hinata.jpg"),
      ],
    );
  }

  Widget _friendRequestItem(String name, String mutual, String image) {
    return ListTile(
      leading: CircleAvatar(radius: 30, backgroundImage: AssetImage(image)),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(mutual),
      trailing: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF47521)),
        child: const Text("Confirm", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}