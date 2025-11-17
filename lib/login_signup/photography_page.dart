import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'artwork_details_page.dart';

class PhotographyPage extends StatefulWidget {
  @override
  _PhotographyPageState createState() => _PhotographyPageState();
}

class _PhotographyPageState extends State<PhotographyPage> {
  List<Map<String, dynamic>> _artworks = [];
  bool isLoading = true;
  bool sortAscending = true;

  @override
  void initState() {
    super.initState();
    _fetchArtworks();
  }

  Future<void> _fetchArtworks() async {
    try {
      final ListResult result = await FirebaseStorage.instance.ref('artworks/Photography').listAll();
      List<Map<String, dynamic>> artworks = [];

      for (var ref in result.items) {
        FullMetadata metadata = await ref.getMetadata();
        String imageUrl = await ref.getDownloadURL();

        String title = metadata.customMetadata?['title'] ?? 'Unknown Title';
        String price = metadata.customMetadata?['price'] ?? '0';

        artworks.add({
          'title': title,
          'price': double.tryParse(price) ?? 0.0,
          'imageUrl': imageUrl,
        });
      }

      setState(() {
        _artworks = artworks;
        _sortArtworks();
        isLoading = false;
      });
    } catch (e) {
      print("Error fetching photography artworks: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  void _sortArtworks() {
    setState(() {
      _artworks.sort((a, b) => sortAscending ? a['price'].compareTo(b['price']) : b['price'].compareTo(a['price']));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Photography',
          style: TextStyle(color: Colors.white), // Ensure text is white
        ),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white), // Ensure back arrow is white
        actions: [
          IconButton(
            icon: Icon(
              sortAscending ? Icons.arrow_downward : Icons.arrow_upward,
              color: Colors.white, // Ensure sort icon is white
            ),
            onPressed: () {
              setState(() {
                sortAscending = !sortAscending;
                _sortArtworks();
              });
            },
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : _artworks.isEmpty
          ? const Center(child: Text('No photography artworks available.'))
          : ListView.builder(
        itemCount: _artworks.length,
        itemBuilder: (context, index) {
          var artwork = _artworks[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.network(
                artwork['imageUrl'],
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.image_not_supported);
                },
              ),
              title: Text(artwork['title']),
              subtitle: Text('Price: \$${artwork['price'].toStringAsFixed(2)}'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ArtworkDetailsPage(
                      imageUrl: artwork['imageUrl'],
                      title: artwork['title'],
                      price: artwork['price'].toStringAsFixed(2),
                      category: 'Photography',
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
