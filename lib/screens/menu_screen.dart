import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF141519), // Crunchyroll Deep Charcoal
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        children: [
          // --- PROFILE HEADER ---
          const Text("Menu",
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)
          ),
          const SizedBox(height: 15),
          InkWell(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF23252B), // Charcoal Grey
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage("assets/img/profile_user.jpg"),
                  ),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Yurei Shiro", // Mula sa iyong Profile
                        style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Text("See your profile", style: TextStyle(color: Colors.white60, fontSize: 14)),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.arrow_drop_down_circle, color: Colors.white60),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // --- GRID SHORTCUTS (Facebook Style) ---
          const Text("All shortcuts",
              style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w600)
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.5,
            children: [
              _buildMenuItem(Icons.history, "Memories"),
              _buildMenuItem(Icons.save_alt, "Saved"),
              _buildMenuItem(Icons.group, "Groups"),
              _buildMenuItem(Icons.video_library, "Video"),
              _buildMenuItem(Icons.storefront, "Marketplace"),
              _buildMenuItem(Icons.event, "Events"),
            ],
          ),

          const SizedBox(height: 20),

          // --- SETTINGS & LOGOUT ---
          _buildListAction(Icons.settings, "Settings & Privacy"),
          _buildListAction(Icons.help, "Help & Support"),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF23252B),
              minimumSize: const Size(double.infinity, 45),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text("Log Out", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // Widget para sa Grid Items
  Widget _buildMenuItem(IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF23252B),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFFF47521), size: 24), // Orange Icons
            const SizedBox(width: 10),
            Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  // Widget para sa List Actions sa ilalim
  Widget _buildListAction(IconData icon, String label) {
    return Column(
      children: [
        const Divider(color: Colors.grey, thickness: 0.2),
        ListTile(
          leading: Icon(icon, color: Colors.white70),
          title: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
          trailing: const Icon(Icons.keyboard_arrow_down, color: Colors.white60),
          onTap: () {},
        ),
      ],
    );
  }
}