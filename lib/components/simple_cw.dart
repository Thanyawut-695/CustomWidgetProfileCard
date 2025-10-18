import 'package:flutter/material.dart';

class MyCustomWidget extends StatelessWidget {
  final String text;
  final Color cl;

  const MyCustomWidget({super.key,  required this.text, this.cl = Colors.purpleAccent});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cl,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text, style: TextStyle(fontSize: 20, color: Colors.white)),
    );
  }
}
