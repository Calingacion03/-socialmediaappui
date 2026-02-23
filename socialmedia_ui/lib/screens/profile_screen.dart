import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Text("Celine Batumbakal", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            Icon(Icons.keyboard_arrow_down, color: Colors.black, size: 18),
          ],
        ),
        actions: [
          IconButton(icon: Icon(Icons.add_box_outlined, color: Colors.black), onPressed: () {}),
          // --- MENU ICON FOR SETTINGS & ACTIVITY ---
          IconButton(
            icon: Icon(Icons.menu, color: Colors.black),
            onPressed: () => _showSettingsMenu(context),
          ),
        ],
      ),
      body: DefaultTabController(
        length: 2,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(child: _buildProfileHeader()),
          ],
          body: Column(
            children: [
              TabBar(
                indicatorColor: Colors.black,
                tabs: [
                  Tab(icon: Icon(Icons.grid_on, color: Colors.black)),
                  Tab(icon: Icon(Icons.assignment_ind_outlined, color: Colors.black)),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _buildPostGrid(),
                    Center(child: Text("Tagged Photos")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(radius: 40, backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=5')),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatColumn("12", "Posts"),
                    _buildStatColumn("450", "Followers"),
                    _buildStatColumn("320", "Following"),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Enjoying the moments", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Follow me on my ig @celinebatumbakal"),
              ],
            ),
          ),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: Text("Edit Profile", style: TextStyle(color: Colors.black)),
                ),
              ),
              SizedBox(width: 5),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: Text("Share Profile", style: TextStyle(color: Colors.black)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(fontSize: 14)),
      ],
    );
  }

  Widget _buildPostGrid() {
    return GridView.builder(
      itemCount: 12,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, crossAxisSpacing: 2, mainAxisSpacing: 2),
      itemBuilder: (context, index) => Image.network(
          'https://picsum.photos/id/${index + 10}/300/300',
          fit: BoxFit.cover
      ),
    );
  }

  // --- SETTINGS & ACTIVITY BOTTOM SHEET ---
  void _showSettingsMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Container(
          padding: EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(leading: Icon(Icons.settings_outlined), title: Text("Settings"), onTap: () {}),
              ListTile(leading: Icon(Icons.history), title: Text("Your Activity"), onTap: () {}),
              ListTile(leading: Icon(Icons.qr_code_scanner), title: Text("QR Code"), onTap: () {}),
              ListTile(leading: Icon(Icons.bookmark_border), title: Text("Saved"), onTap: () {}),
            ],
          ),
        );
      },
    );
  }
}