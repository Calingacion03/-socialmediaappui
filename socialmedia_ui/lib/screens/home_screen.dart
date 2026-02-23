import 'package:flutter/material.dart';
import '../models/post_model.dart';
import 'chat_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Map<String, String>> storyData = [
    {"name": "Your Story", "image": "https://i.pravatar.cc/150?img=44.jpg"},
    {"name": "Mayumi Salas", "image": "https://i.pravatar.cc/150?img=11"},
    {"name": "Maria Clara", "image": "https://i.pravatar.cc/150?img=20"},
    {"name": "Johnley Otom", "image": "https://i.pravatar.cc/150?img=33"},
    {"name": "Miggy tonton", "image": "https://i.pravatar.cc/150?img=45"},
    {"name": "Ryan Bang", "image": "https://i.pravatar.cc/150?img=50"},
    {"name": "Juan Pedal", "image": "https://i.pravatar.cc/150?img=68"},
  ];

  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      _buildHomeBody(),
      Center(child: Text("Search Screen")),
      Center(child: Text("Reels Screen")),
      Center(child: Text("Shop Screen")),
      ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _selectedIndex == 0
          ? AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: false,
        title: Text(
          "InstaMemories",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 24),
        ),
        actions: [
          IconButton(icon: Icon(Icons.add_box_outlined, color: Colors.black), onPressed: () {}),
          IconButton(icon: Icon(Icons.favorite_border, color: Colors.black), onPressed: () {}),
          IconButton(
            icon: Icon(Icons.send_outlined, color: Colors.black),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ChatScreen())),
          ),
        ],
      )
          : null,
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(icon: Icon(_selectedIndex == 0 ? Icons.home_filled : Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.movie_outlined), label: 'Reels'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Shop'),
          BottomNavigationBarItem(
            icon: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: _selectedIndex == 4 ? Colors.black : Colors.transparent,
                    width: 1.5
                ),
              ),
              child: CircleAvatar(
                  radius: 12,
                  backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=5')
              ),
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeBody() {
    return RefreshIndicator(
      onRefresh: () async => await Future.delayed(Duration(seconds: 1)),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                // 2. UPDATE THIS: Use storyData.length
                itemCount: storyData.length,
                itemBuilder: (context, index) => _buildStory(
                  storyData[index]['name']!,
                  storyData[index]['image']!,
                ),
              ),
            ),
            Divider(height: 1),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: mockPosts.length,
              itemBuilder: (context, index) => _buildPostCard(mockPosts[index]),
            ),
          ],
        ),
      ),
    );
  }

  // 3. REVISED METHOD: Accepts name and image instead of just index
  Widget _buildStory(String name, String imageUrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(colors: [Colors.yellow, Colors.orange, Colors.red, Colors.purple]),
            ),
            child: CircleAvatar(
              radius: 30,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                  radius: 27,
                  backgroundImage: NetworkImage(imageUrl) // USES IMAGE URL FROM LIST
              ),
            ),
          ),
          SizedBox(height: 4),
          Text(name, style: TextStyle(fontSize: 12)), // USES NAME FROM LIST
        ],
      ),
    );
  }

  Widget _buildPostCard(Post post) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: CircleAvatar(backgroundImage: NetworkImage(post.profileImage)),
          title: Text(post.username, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          trailing: Icon(Icons.more_horiz),
        ),
        Image.network(post.postImage, width: double.infinity, height: 400, fit: BoxFit.cover),
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Icon(Icons.favorite_border, size: 28),
              SizedBox(width: 16),
              Icon(Icons.chat_bubble_outline, size: 26),
              SizedBox(width: 16),
              Icon(Icons.send_outlined, size: 26),
              Spacer(),
              Icon(Icons.bookmark_border, size: 28),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("${post.likes} likes", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              RichText(
                text: TextSpan(
                  style: TextStyle(color: Colors.black, fontSize: 14),
                  children: [
                    TextSpan(text: "${post.username} ", style: TextStyle(fontWeight: FontWeight.bold)),
                    TextSpan(text: post.caption),
                  ],
                ),
              ),
              SizedBox(height: 12),
            ],
          ),
        ),
      ],
    );
  }
}