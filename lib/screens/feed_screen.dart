import 'package:flutter/material.dart';
import '../models/post.dart';
import '../widgets/post_card.dart';
import 'friends_screen.dart';
import 'messages_screen.dart';
import 'notifications_screen.dart';
import 'menu_screen.dart';
import 'search_screen.dart'; // Siguraduhing imported ito

class FeedScreen extends StatefulWidget {
  @override
  _FeedScreenState createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  // Sample Data gamit ang iyong asset paths
  final List<Post> posts = [
    Post(
      username: "Naruto Uzumaki",
      profileImage: "assets/img/profile_naruto.jpg",
      timeAgo: "12 mins",
      postText: "I'm going to be the Hokage! Believe it! 🍜",
      postImage: "assets/img/naruto.jpg",
    ),
    Post(
      username: "Monkey D. Luffy",
      profileImage: "assets/img/profile_luffy.jpg",
      timeAgo: "1 hour",
      postText: "Found some meat on a random island. Best day ever! 🍖🏴‍☠️",
      postImage: "assets/img/luffy.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        // Dark Background para sa buong screen
        backgroundColor: const Color(0xFF141519),
        appBar: AppBar(
          // AppBar na sumusunod sa Crunchyroll charcoal background
          backgroundColor: const Color(0xFF141519),
          elevation: 0,
          title: const Text(
            "Animebook",
            style: TextStyle(
              color: Color(0xFFF47521), // Crunchyroll Orange
              fontWeight: FontWeight.bold,
              fontSize: 26,
              letterSpacing: -1.2,
            ),
          ),
          bottom: TabBar(
            indicatorColor: const Color(0xFFF47521),
            indicatorWeight: 3,
            labelColor: const Color(0xFFF47521),
            unselectedLabelColor: Colors.white60,
            tabs: [
              const Tab(icon: Icon(Icons.newspaper)), // Home
              _buildTabWithBadge(Icons.people, "1"),  // Friends
              const Tab(icon: Icon(Icons.chat_bubble)), // Messages
              _buildTabWithBadge(Icons.public, "2"),  // Notifications
              const Tab(icon: Icon(Icons.search)),    // Search
              const Tab(icon: Icon(Icons.menu)),      // Menu
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildHomeFeed(),
            FriendsScreen(),
            MessagesScreen(),
            NotificationsScreen(),
            SearchScreen(),
            MenuScreen(),// Ang bagong Search Screen na ginawa natin
            const Center(child: Text("Menu Page", style: TextStyle(color: Colors.white))),
          ],
        ),
      ),
    );
  }

  // --- UI para sa News Feed ---
  Widget _buildHomeFeed() {
    return ListView(
      padding: const EdgeInsets.only(top: 8),
      children: [
        // Create Post Container (Charcoal Grey)
        Container(
          color: const Color(0xFF23252B),
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
          child: Column(
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage("assets/img/profile_user.jpg"),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFF141519), // Darker inner box
                        border: Border.all(color: Colors.grey[800]!),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: const Text(
                        "What's on your mind?",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 25, color: Colors.grey, thickness: 0.2),
              IntrinsicHeight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildPostOption(Icons.videocam, Colors.redAccent, "Live"),
                    VerticalDivider(color: Colors.grey[800], thickness: 0.5),
                    _buildPostOption(Icons.photo_library, Colors.greenAccent, "Photo"),
                    VerticalDivider(color: Colors.grey[800], thickness: 0.5),
                    _buildPostOption(Icons.location_on, const Color(0xFFF47521), "Check In"),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),

        // Loop para sa mga Posts
        ...posts.map((post) => PostCard(post: post)).toList(),

        const SizedBox(height: 20),
      ],
    );
  }

  // Helper para sa buttons sa Create Post UI
  Widget _buildPostOption(IconData icon, Color color, String label) {
    return InkWell(
      onTap: () {},
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.white70, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  // Widget para sa Tab na may Orange Notification Badge
  Widget _buildTabWithBadge(IconData icon, String count) {
    return Tab(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(icon),
          Positioned(
            right: -10,
            top: -5,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: const Color(0xFFF47521), // Crunchyroll Orange Badge
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: const Color(0xFF141519), width: 1),
              ),
              constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
              child: Text(
                count,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}