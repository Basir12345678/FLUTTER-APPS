import 'package:flutter/material.dart';

class CheckboxScreen extends StatefulWidget {
  const CheckboxScreen({super.key});

  @override
  State<CheckboxScreen> createState() => _CheckboxScreenState();
}

class _CheckboxScreenState extends State<CheckboxScreen> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkbox Widget'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(icon: const Icon(Icons.home), onPressed: () => Navigator.pop(context)),
      ),
      body: Center(
        child: CheckboxListTile(
          title: const Text('Accept Terms & Conditions', style: TextStyle(color: Colors.black87)),
          value: isChecked,
          activeColor: Colors.black,
          onChanged: (value) => setState(() => isChecked = value!),
        ),
      ),
    );
  }
}
