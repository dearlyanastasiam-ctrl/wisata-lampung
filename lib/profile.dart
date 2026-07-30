import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),

          /// FOTO PROFILE
          const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage("assets/images/profile.jpg"),
          ),

          const SizedBox(height: 15),

          /// NAMA
          const Text(
            "Enjelita",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const Text(
            "Mahasiswa",
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 30),

          /// MENU
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text("Edit Profile"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Logout"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}