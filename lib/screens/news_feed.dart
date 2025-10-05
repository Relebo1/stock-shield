import 'package:flutter/material.dart';
import 'dart:math';

class NewsFeed extends StatelessWidget {
  final List<String> villages;
  final List<String> imageUrls;

  const NewsFeed({super.key, required this.villages, required this.imageUrls});

  @override
  Widget build(BuildContext context) {
    final random = Random();

    return Container(
      color: const Color(0xFF0D1B2A),
      child: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: 10,
        itemBuilder: (context, index) {
          final village = villages[random.nextInt(villages.length)];
          final imageUrl = imageUrls[random.nextInt(imageUrls.length)];
          final timeAgo = "${random.nextInt(12) + 1}h ago";

          return Card(
            color: const Color(0xFF1B263B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFFFA500),
                    child: const Icon(Icons.shield, color: Colors.white),
                  ),
                  title: Text(
                    "Report from $village",
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(timeAgo, style: const TextStyle(color: Colors.white70)),
                  trailing: const Icon(Icons.more_horiz, color: Colors.white70),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Text(
                    "A livestock theft was reported in $village. Stay alert!",
                    style: const TextStyle(color: Colors.white70),
                  ),
                ),
                const SizedBox(height: 8),
                Image.network(imageUrl, fit: BoxFit.cover, height: 180),
                const SizedBox(height: 8),
              ],
            ),
          );
        },
      ),
    );
  }
}
