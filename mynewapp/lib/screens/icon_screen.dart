import 'package:flutter/material.dart';

class IconScreen extends StatelessWidget {
  const IconScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Icon Widget'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(icon: const Icon(Icons.home), onPressed: () => Navigator.pop(context)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.home, size: 60, color: Colors.black),
            SizedBox(height: 20),
            Icon(Icons.favorite, size: 60, color: Colors.grey),
            SizedBox(height: 20),
            Icon(Icons.settings, size: 60, color: Colors.black54),
          ],
        ),
      ),
    );
  }
}
