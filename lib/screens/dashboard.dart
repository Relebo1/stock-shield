import 'package:flutter/material.dart';
import 'news_feed.dart';
import 'alerts_feed.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  final List<String> villages = [
    "Maseru", "Mokhotlong", "Butha-Buthe", "Mafeteng",
    "Mohale's Hoek", "Quthing", "Qacha's Nek", "Leribe",
  ];

  final List<String> imageUrls = [
    "https://picsum.photos/400/200?random=1",
    "https://picsum.photos/400/200?random=2",
    "https://picsum.photos/400/200?random=3",
    "https://picsum.photos/400/200?random=4",
    "https://picsum.photos/400/200?random=5",
  ];

  final List<String> reporters = [
    "Farmer Motsoeli", "Farmer Thabo", "Chief Mokete",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(),
      appBar: _buildAppBar(),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Drawer _buildDrawer() {
    return Drawer(
      child: Container(
        color: const Color(0xFF0D1B2A),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF1B263B)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xFFFFA500),
                    child: Icon(Icons.shield, color: Colors.white, size: 30),
                  ),
                  SizedBox(height: 10),
                  Text("Welcome, Farmer",
                      style: TextStyle(color: Colors.white, fontSize: 18)),
                  Text("farm@example.com",
                      style: TextStyle(color: Colors.white70, fontSize: 14)),
                ],
              ),
            ),
            _drawerItem(Icons.feed, "News Feed", 0),
            _drawerItem(Icons.report, "Reports", 1),
            _drawerItem(Icons.notifications_active, "Alerts", 2),
            _drawerItem(Icons.person, "Profile", 3),
          ],
        ),
      ),
    );
  }

  ListTile _drawerItem(IconData icon, String title, int index) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: () {
        setState(() => _currentIndex = index);
        Navigator.pop(context);
      },
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF1B263B),
      elevation: 4,
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFFFFA500)),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      title: const Text("StockShield",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications, color: Color(0xFFFFA500)),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.message, color: Color(0xFFFFA500)),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildBody() {
    if (_currentIndex == 0) {
      return NewsFeed(villages: villages, imageUrls: imageUrls);
    } else if (_currentIndex == 2) {
      return AlertsFeed(villages: villages, reporters: reporters, imageUrls: imageUrls);
    } else {
      return Center(
        child: Text(
          _currentIndex == 1 ? "Reports Page" : "Profile Page",
          style: const TextStyle(color: Colors.white, fontSize: 24),
        ),
      );
    }
  }

  BottomNavigationBar _buildBottomNav() {
    return BottomNavigationBar(
      backgroundColor: const Color(0xFF1B263B),
      selectedItemColor: const Color(0xFFFFA500),
      unselectedItemColor: Colors.white70,
      currentIndex: _currentIndex,
      onTap: (index) => setState(() => _currentIndex = index),
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.feed), label: "Feed"),
        BottomNavigationBarItem(icon: Icon(Icons.report), label: "Reports"),
        BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Alerts"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ],
    );
  }
}
