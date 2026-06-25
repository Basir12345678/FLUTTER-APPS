import 'package:flutter/material.dart';

class ColumnRowScreen extends StatelessWidget {
  const ColumnRowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Column & Row'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(icon: const Icon(Icons.home), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Column Example:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 10),
            Column(
              children: [
                Container(color: Colors.black, height: 50, width: 100, child: const Center(child: Text('Box 1', style: TextStyle(color: Colors.white)))),
                Container(color: Colors.grey.shade700, height: 50, width: 100, child: const Center(child: Text('Box 2', style: TextStyle(color: Colors.white)))),
                Container(color: Colors.grey.shade400, height: 50, width: 100, child: const Center(child: Text('Box 3', style: TextStyle(color: Colors.white)))),
              ],
            ),
            const SizedBox(height: 30),
            const Text('Row Example:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(color: Colors.black, height: 50, width: 50, child: const Center(child: Text('1', style: TextStyle(color: Colors.white)))),
                Container(color: Colors.grey.shade700, height: 50, width: 50, child: const Center(child: Text('2', style: TextStyle(color: Colors.white)))),
                Container(color: Colors.grey.shade400, height: 50, width: 50, child: const Center(child: Text('3', style: TextStyle(color: Colors.white)))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
