import 'package:flutter/material.dart';

class Leaderboard extends StatelessWidget {
  const Leaderboard({super.key});

  @override
  Widget build(BuildContext context) {
    final mockData = [
      {"name": "Alice", "donations": 8000},
      {"name": "Bob", "donations": 6500},
      {"name": "Charlie", "donations": 6000},
      {"name": "Dave", "donations": 5500},
      {"name": "Eve", "donations": 5000},
    ];

    return Scaffold(
 
      body: Container(
        width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
            Color(0xFF2193b0), Color(0xFF6dd5ed),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            )
          ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.only(top: 50,left: 10),
              child: Text(
                "Leaderboard",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            Divider(indent: 10,endIndent: 170,color: Colors.white,),
            Expanded(
              child: ListView.builder(
                itemCount: mockData.length,
                itemBuilder: (context, index) {
                  final user = mockData[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.white,
                      foregroundColor:  Colors.blue,
                      child: Text("#${index + 1}",style: TextStyle(fontSize: 18),),
                    ),
                    title: Text(
                      user["name"] as String,
                      style: const TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.bold),
                    ),
                    trailing: Text(
                      "₹${user['donations']}",
                      style: const TextStyle(fontSize: 20,color: Colors.black),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
