import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  final List<String> recentSearches = ["Naruto Shippuden", "One Piece", "Jujutsu Kaisen"];
  final List<Map<String, String>> suggestions = [
    {"title": "Solo Leveling", "category": "Action / Fantasy"},
    {"title": "Spy x Family", "category": "Comedy / Slice of Life"},
    {"title": "Chainsaw Man", "category": "Action / Horror"},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF141519), // Crunchyroll Deep Charcoal
      child: Column(
        children: [
          // Search Input UI
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Search anime, characters, or friends...",
                hintStyle: const TextStyle(color: Colors.white60),
                prefixIcon: const Icon(Icons.search, color: Color(0xFFF47521)),
                filled: true,
                fillColor: const Color(0xFF23252B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView(
              children: [
                _buildSectionHeader("Recent Searches"),
                ...recentSearches.map((item) => ListTile(
                  leading: const Icon(Icons.history, color: Colors.grey),
                  title: Text(item, style: const TextStyle(color: Colors.white)),
                  trailing: const Icon(Icons.close, color: Colors.grey, size: 18),
                )),

                const Divider(color: Colors.grey, thickness: 0.2),

                _buildSectionHeader("Suggested for You"),
                ...suggestions.map((item) => ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFF47521),
                    child: Icon(Icons.trending_up, color: Colors.white),
                  ),
                  title: Text(item['title']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  subtitle: Text(item['category']!, style: const TextStyle(color: Colors.white60)),
                  onTap: () {},
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFFF47521), // Tango Orange
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}