import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UploadArtworkPage extends StatefulWidget {
  @override
  _UploadArtworkPageState createState() => _UploadArtworkPageState();
}

class _UploadArtworkPageState extends State<UploadArtworkPage> {
  final _formKey = GlobalKey<FormState>();
  File? _image;
  final _picker = ImagePicker();
  String _selectedCategory = 'Paintings';
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();

  Future<void> _pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No image selected.')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to pick image: $e')),
      );
    }
  }

  Future<String> _uploadImage(File image) async {
    try {
      // Use title as filename to keep naming meaningful
      String fileName = "${_titleController.text.trim().replaceAll(' ', '_')}.jpg";
      final ref = FirebaseStorage.instance.ref().child('artworks/$_selectedCategory/$fileName');

      // Upload with metadata
      SettableMetadata metadata = SettableMetadata(
        customMetadata: {
          'title': _titleController.text.trim(),
          'price': _priceController.text.trim(),
        },
      );

      await ref.putFile(image, metadata);
      return await ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to upload image: $e');
    }
  }

  Future<void> _submitArtwork() async {
    if (_formKey.currentState!.validate() && _image != null) {
      try {
        String imageUrl = await _uploadImage(_image!);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Artwork uploaded successfully!')),
        );

        _formKey.currentState!.reset();
        setState(() {
          _image = null;
        });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to upload artwork: $e')),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete the form and upload an image.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Artwork')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                DropdownButtonFormField(
                  value: _selectedCategory,
                  items: ['Paintings', 'Sculptures', 'Photography', 'DigitalArt']
                      .map((category) => DropdownMenuItem(value: category, child: Text(category)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedCategory = value.toString();
                    });
                  },
                  decoration: const InputDecoration(labelText: 'Select Category'),
                ),
                GestureDetector(
                  onTap: _pickImage,
                  child: _image == null
                      ? Container(
                    height: 150,
                    color: Colors.grey[300],
                    child: const Icon(Icons.add_a_photo),
                  )
                      : Image.file(_image!, height: 150, fit: BoxFit.cover),
                ),
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (value) => value!.isEmpty ? 'Enter a title' : null,
                ),
                TextFormField(
                  controller: _priceController,
                  decoration: const InputDecoration(labelText: 'Price'),
                  keyboardType: TextInputType.number,
                  validator: (value) => value!.isEmpty ? 'Enter a price' : null,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _submitArtwork,
                  child: const Text('Submit Artwork'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
