import 'package:flutter/material.dart';
import '../models/post.dart';

class PostCard extends StatelessWidget {
  final Post post;

  PostCard({required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 5.0),
      elevation: 0.5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(backgroundImage: NetworkImage(post.profileImage)),
            title: Text(post.username, style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(post.timeAgo),
            trailing: Icon(Icons.more_horiz),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: Text(post.postText),
          ),
          if (post.postImage != null) Image.network(post.postImage!),
          Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildButton(Icons.thumb_up_alt_outlined, "Like"),
              _buildButton(Icons.mode_comment_outlined, "Comment"),
              _buildButton(Icons.share_outlined, "Share"),
            ],
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildButton(IconData icon, String label) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.grey[600], size: 20),
      label: Text(label, style: TextStyle(color: Colors.grey[600])),
    );
  }
}