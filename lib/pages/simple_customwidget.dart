import 'package:flutter/material.dart';
import '../components/simple_cw.dart';

class SimpleCustomWidget extends StatefulWidget {
  const SimpleCustomWidget({super.key});

  @override
  State<SimpleCustomWidget> createState() => _SimpleCustomWidgetState();
}

class _SimpleCustomWidgetState extends State<SimpleCustomWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Custom widget"),
        centerTitle: true,
        titleTextStyle: TextStyle(fontSize: 30, color: Colors.black),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            MyCustomWidget(text: "Hello Flutter", cl: Colors.red),
            MyCustomWidget(text: "Welcom to Custom Widget", cl: Colors.green),
            MyCustomWidget(text: "Good", cl: Colors.lightBlue),
            MyCustomWidget(text: "Morning", cl: Colors.yellowAccent),
            MyCustomWidget(text: "No send Color Use Default Color"),
          ],
        ),
      ),
    );
  }
}
