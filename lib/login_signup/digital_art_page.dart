// // import 'package:firebase_storage/firebase_storage.dart';
// // import 'package:flutter/material.dart';
// // import 'artwork_details_page.dart';
// //
// // class DigitalArtPage extends StatefulWidget {
// //   @override
// //   _DigitalArtPageState createState() => _DigitalArtPageState();
// // }
// //
// // class _DigitalArtPageState extends State<DigitalArtPage> {
// //   List<Reference> _imageRefs = [];
// //   bool isLoading = true;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _fetchArtworks();
// //   }
// //
// //   Future<void> _fetchArtworks() async {
// //     try {
// //       final ListResult result = await FirebaseStorage.instance.ref('artworks/DigitalArt').listAll();
// //       setState(() {
// //         _imageRefs = result.items;
// //         isLoading = false;
// //       });
// //     } catch (e) {
// //       print("Error fetching digital art: $e");
// //       setState(() {
// //         isLoading = false;
// //       });
// //     }
// //   }
// //
// //   Future<Map<String, String>> _fetchMetadata(Reference imageRef) async {
// //     try {
// //       FullMetadata metadata = await imageRef.getMetadata();
// //       return {
// //         'title': metadata.customMetadata?['title'] ?? 'Unknown Title',
// //         'price': metadata.customMetadata?['price'] ?? 'Unknown Price',
// //       };
// //     } catch (e) {
// //       return {'title': 'Unknown Title', 'price': 'Unknown Price'};
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text('Digital Art'), backgroundColor: Colors.black),
// //       body: isLoading
// //           ? const Center(child: CircularProgressIndicator())
// //           : _imageRefs.isEmpty
// //           ? const Center(child: Text('No digital artworks available.'))
// //           : ListView.builder(
// //         itemCount: _imageRefs.length,
// //         itemBuilder: (context, index) {
// //           Reference imageRef = _imageRefs[index];
// //
// //           return FutureBuilder<Map<String, String>>(
// //             future: _fetchMetadata(imageRef),
// //             builder: (context, metadataSnapshot) {
// //               if (!metadataSnapshot.hasData) {
// //                 return const Center(child: CircularProgressIndicator());
// //               }
// //               String title = metadataSnapshot.data!['title']!;
// //               String price = metadataSnapshot.data!['price']!;
// //
// //               return FutureBuilder<String>(
// //                 future: imageRef.getDownloadURL(),
// //                 builder: (context, imageSnapshot) {
// //                   if (!imageSnapshot.hasData) {
// //                     return const Center(child: CircularProgressIndicator());
// //                   }
// //                   String imageUrl = imageSnapshot.data!;
// //
// //                   return Card(
// //                     margin: const EdgeInsets.all(10),
// //                     child: ListTile(
// //                       leading: Image.network(
// //                         imageUrl,
// //                         width: 50,
// //                         height: 50,
// //                         fit: BoxFit.cover,
// //                         errorBuilder: (context, error, stackTrace) {
// //                           return const Icon(Icons.image_not_supported);
// //                         },
// //                       ),
// //                       title: Text(title),
// //                       subtitle: Text('Price: \$${price}'),
// //                       onTap: () {
// //                         Navigator.push(
// //                           context,
// //                           MaterialPageRoute(
// //                             builder: (context) => ArtworkDetailsPage(
// //                               imageUrl: imageUrl,
// //                               title: title,
// //                               price: price,
// //                               category: 'Digital Art',
// //                             ),
// //                           ),
// //                         );
// //                       },
// //                     ),
// //                   );
// //                 },
// //               );
// //             },
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }
//
//
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/material.dart';
// import 'artwork_details_page.dart';
//
// class DigitalArtPage extends StatefulWidget {
//   @override
//   _DigitalArtPageState createState() => _DigitalArtPageState();
// }
//
// class _DigitalArtPageState extends State<DigitalArtPage> {
//   List<Map<String, dynamic>> _artworks = [];
//   bool isLoading = true;
//   bool sortAscending = true; // Default sorting order
//
//   @override
//   void initState() {
//     super.initState();
//     _fetchArtworks();
//   }
//
//   Future<void> _fetchArtworks() async {
//     try {
//       final ListResult result = await FirebaseStorage.instance.ref('artworks/DigitalArt').listAll();
//       List<Map<String, dynamic>> artworks = [];
//
//       for (var ref in result.items) {
//         FullMetadata metadata = await ref.getMetadata();
//         String imageUrl = await ref.getDownloadURL();
//
//         String title = metadata.customMetadata?['title'] ?? 'Unknown Title';
//         String price = metadata.customMetadata?['price'] ?? '0'; // Default price to 0 if not found
//
//         artworks.add({
//           'title': title,
//           'price': double.tryParse(price) ?? 0.0, // Convert price to double for sorting
//           'imageUrl': imageUrl,
//         });
//       }
//
//       setState(() {
//         _artworks = artworks;
//         _sortArtworks();
//         isLoading = false;
//       });
//     } catch (e) {
//       print("Error fetching digital art: $e");
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   void _sortArtworks() {
//     setState(() {
//       _artworks.sort((a, b) => sortAscending
//           ? a['price'].compareTo(b['price']) // Ascending order
//           : b['price'].compareTo(a['price'])); // Descending order
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Digital Art'),
//         backgroundColor: Colors.black,
//         actions: [
//           IconButton(
//             icon: Icon(sortAscending ? Icons.arrow_downward : Icons.arrow_upward),
//             onPressed: () {
//               setState(() {
//                 sortAscending = !sortAscending; // Toggle sorting order
//                 _sortArtworks();
//               });
//             },
//           ),
//         ],
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : _artworks.isEmpty
//           ? const Center(child: Text('No digital artworks available.'))
//           : ListView.builder(
//         itemCount: _artworks.length,
//         itemBuilder: (context, index) {
//           var artwork = _artworks[index];
//
//           return Card(
//             margin: const EdgeInsets.all(10),
//             child: ListTile(
//               leading: Image.network(
//                 artwork['imageUrl'],
//                 width: 50,
//                 height: 50,
//                 fit: BoxFit.cover,
//                 errorBuilder: (context, error, stackTrace) {
//                   return const Icon(Icons.image_not_supported);
//                 },
//               ),
//               title: Text(artwork['title']),
//               subtitle: Text('Price: \$${artwork['price'].toStringAsFixed(2)}'),
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => ArtworkDetailsPage(
//                       imageUrl: artwork['imageUrl'],
//                       title: artwork['title'],
//                       price: artwork['price'].toStringAsFixed(2),
//                       category: 'Digital Art',
//                     ),
//                   ),
//                 );
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'artwork_details_page.dart';

class DigitalArtPage extends StatefulWidget {
  @override
  _DigitalArtPageState createState() => _DigitalArtPageState();
}

class _DigitalArtPageState extends State<DigitalArtPage> {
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
      final ListResult result = await FirebaseStorage.instance.ref('artworks/DigitalArt').listAll();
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
      print("Error fetching digital art: $e");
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
          'Digital Art',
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
          ? const Center(child: Text('No digital artworks available.'))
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




              },
            ),
          );
        },
      ),
    );
  }
}
