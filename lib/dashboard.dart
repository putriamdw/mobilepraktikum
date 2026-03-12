import 'package:flutter/material.dart';

class Dashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Color(0xFF4A90E2),
        elevation: 0,
        title: Text("Dashboard"),
      ),
      body: Column(
        children: [

          // Header (container dalam column)
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF4A90E2), Color(0xFF6FB1FC)],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Text(
              "Selamat Datang Putri 👋",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SizedBox(height: 20),

          // Row menu icon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildIcon(Icons.home, "Home"),
              _buildIcon(Icons.person, "Profile"),
              _buildIcon(Icons.settings, "Settings"),
            ],
          ),

          SizedBox(height: 20),

          // Stack (Banner)
          Stack(
            children: [
              Container(
                height: 130,
                margin: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF43CEA2), Color(0xFF185A9D)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              Positioned(
                top: 45,
                left: 40,
                child: Text(
                  "Promo Spesial Hari Ini 🎉",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            ],
          ),

          SizedBox(height: 20),

          // Gridview menu
          Expanded(
            child: GridView.count(
              padding: EdgeInsets.symmetric(horizontal: 20),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              children: List.generate(4, (index) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 8,
                        offset: Offset(2, 4),
                      )
                    ],
                  ),
                  child: Center(
                    child: Text(
                      "Menu ${index + 1}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4A90E2),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          // =========================
          // LISTVIEW
          // =========================
          SizedBox(
            height: 120,
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildListTile("Item 1", Icons.star),
                _buildListTile("Item 2", Icons.notifications),
                _buildListTile("Item 3", Icons.shopping_cart),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget untuk icon menu
  Widget _buildIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFF4A90E2).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: Color(0xFF4A90E2),
            size: 28,
          ),
        ),
        SizedBox(height: 5),
        Text(label),
      ],
    );
  }

  // Widget untuk listtile
  Widget _buildListTile(String title, IconData icon) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(icon, color: Color(0xFF4A90E2)),
        title: Text(title),
      ),
    );
  }
}