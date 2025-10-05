import 'package:flutter/material.dart';
import 'dart:math';

class AlertsFeed extends StatelessWidget {
  final List<String> villages;
  final List<String> reporters;
  final List<String> imageUrls;

  const AlertsFeed({
    super.key,
    required this.villages,
    required this.reporters,
    required this.imageUrls,
  });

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
          final reporter = reporters[random.nextInt(reporters.length)];
          final imageUrl = imageUrls[random.nextInt(imageUrls.length)];
          final timeAgo = "${random.nextInt(24) + 1}h ago";
          final suspects = ["Unknown", "John Doe", "Local gang", "Stray herder"];
          final suspect = suspects[random.nextInt(suspects.length)];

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
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text(
                    reporter,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(timeAgo, style: const TextStyle(color: Colors.white70)),
                  trailing: const Icon(Icons.more_horiz, color: Colors.white70),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Text(
                    "Alert: Livestock went missing in $village. Last seen near the river. Suspected: $suspect.",
                    style: const TextStyle(color: Colors.white70),
                  ),
                ),
                const SizedBox(height: 8),
                Image.network(imageUrl, fit: BoxFit.cover, height: 180),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.thumb_up, color: Color(0xFFFFA500)),
                        label: const Text("React", style: TextStyle(color: Colors.white70)),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.comment, color: Color(0xFFFFA500)),
                        label: const Text("Comment", style: TextStyle(color: Colors.white70)),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.link, color: Color(0xFFFFA500)),
                        label: const Text("Copy", style: TextStyle(color: Colors.white70)),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.share, color: Color(0xFFFFA500)),
                        label: const Text("Share", style: TextStyle(color: Colors.white70)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          );
        },
      ),
    );
  }
}
