import 'package:flutter/material.dart';
import 'upload_artwork.dart';
import 'chatbot_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double posX = 300; // Initial X position
  double posY = 500; // Initial Y position

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AuctiArts',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // Featured Artworks Section
                _buildSectionTitle('Featured Artworks'),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      'assets/images/auction2.jpg', // Replace with actual image
                      height: 300,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // Categories Section
                _buildSectionTitle('Categories'),
                SizedBox(
                  height: 100,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildCategoryCard('Paintings', Icons.brush, context, '/paintings'),
                      _buildCategoryCard('Sculptures', Icons.account_balance, context, '/sculptures'),
                      _buildCategoryCard('Photography', Icons.camera_alt, context, '/photography'),
                      _buildCategoryCard('Digital Art', Icons.computer, context, '/digitalArt'),
                    ],
                  ),
                ),

                // Popular Auctions Section
                _buildSectionTitle('Popular Auctions'),
                _buildPopularAuctionsList(),

                const SizedBox(height: 100), // Extra space for floating button
              ],
            ),
          ),

          // Upload Artwork Button
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UploadArtworkPage(),
                  ),
                );
              },
              child: const Text(
                "Upload Artwork",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),

          // Draggable Chatbot Button
          Positioned(
            left: posX,
            top: posY,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  posX += details.delta.dx;
                  posY += details.delta.dy;
                });
              },
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChatbotScreen()),
                );
              },

              child: CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: ClipOval(
                  child: Image.asset(
                    'assets/chatbot.png', // Replace with actual chatbot image
                    fit: BoxFit.cover,
                    width: 50,
                    height: 50,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Reusable Section Title Widget
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // Category Card Widget
  Widget _buildCategoryCard(String title, IconData icon, BuildContext context, String routeName) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, routeName);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: Colors.black),
            const SizedBox(height: 5),
            Text(
              title,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // Build Popular Auctions ListView dynamically
  Widget _buildPopularAuctionsList() {
    final popularAuctions = [
      {'title': 'Sunset Painting', 'price': '\$500', 'image': 'assets/images/category1.jpg'},
      {'title': 'Modern Sculpture', 'price': '\$1000', 'image': 'assets/images/category1.jpg'},
      {'title': 'Wildlife Photography', 'price': '\$750', 'image': 'assets/images/category1.jpg'},
    ];

    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: popularAuctions.length,
      itemBuilder: (context, index) {
        final auction = popularAuctions[index];
        return ListTile(
          leading: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: AssetImage(auction['image']!), // Replace with actual image
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: Text(auction['title']!),
          subtitle: Text('Starting Price: ${auction['price']}'),
          trailing: const Icon(Icons.arrow_forward),
          onTap: () {
            // TODO: Navigate to auction details page
          },
        );
      },
    );
  }
}
