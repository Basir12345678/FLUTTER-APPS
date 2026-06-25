import 'package:flutter/material.dart';

class ImageScreen extends StatelessWidget {
  const ImageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image Widget'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(icon: const Icon(Icons.home), onPressed: () => Navigator.pop(context)),
      ),
      body: Column(
        children: [
          const SizedBox(height: 80),
          const Text('Network Image', style: TextStyle(fontSize: 22, color: Colors.black87)),
          const SizedBox(height: 10),
          Image.network(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRqMk8ld00fg_xyy5CYJsvQeYRAsT2edoflKWtKEE0Syg&s',
            height: 120,
          ),
          const SizedBox(height: 20),
          const Text('Placeholder Box', style: TextStyle(fontSize: 18, color: Colors.black87)),
          const SizedBox(height: 10),
          Container(
            height: 120,
            width: 120,
            color: Colors.grey.shade300,
            child: const Center(child: Text('Asset Image', style: TextStyle(color: Colors.black54))),
          ),
        ],
      ),
    );
  }
}
