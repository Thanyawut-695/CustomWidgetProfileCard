import 'package:flutter/material.dart';

class MyProfileCustomWidget extends StatelessWidget {
  final String imageURL;
  final String name;
  final String position;
  final String email;
  final String phone;

  const MyProfileCustomWidget({
    super.key,
    required this.imageURL,
    required this.name,
    required this.position,
    required this.email,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 500,
      height: 400,
      padding: EdgeInsets.only(top: 50),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(),
            spreadRadius: 2,
            blurRadius: 8,
            offset: Offset(4, 4)
          )
        ]
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ClipOval(
            child: Image.network(
              imageURL,
              width: 150,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.account_circle_outlined, size: 30),
              SizedBox(width: 10),
              Text(
                name,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Text(
            position,
            style: TextStyle(fontSize: 15, color: Colors.grey[600]),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.email_outlined, size: 30, color: Colors.blue),
              SizedBox(width: 10),
              Text(email, style: TextStyle(fontSize: 20, color: Colors.black)),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.phone, size: 30, color: Colors.green),
              SizedBox(width: 10),
              Text(phone, style: TextStyle(fontSize: 20, color: Colors.black)),
            ],
          )
        ],
      ),
    );
  }
}
