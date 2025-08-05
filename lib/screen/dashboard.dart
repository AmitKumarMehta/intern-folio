import 'package:flutter/material.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              // const Color.fromARGB(255, 77, 255, 211),
              // const Color.fromARGB(255, 151, 243, 31)
             Color(0xFF2193b0), Color(0xFF6dd5ed)
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Container(
          margin: EdgeInsets.only(left: 10, right: 10, top: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.only(top: 40,left: 10),
                child: Text(
                  "Dashboard",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 0, 0, 0),
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Divider(indent: 10,endIndent: 170,color: Colors.white,),
              SizedBox(height: 20),
              const Text(
                "Hello, Intern Name!",
                style: TextStyle(
                  fontSize: 26,
                  fontStyle: FontStyle.italic,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Referral Code: yourname2025",
                style: TextStyle(fontSize: 18,color: Colors.white),
              ),
              const SizedBox(height: 20),
              Card(
                color: const Color.fromARGB(255, 95, 234, 201),
                child: ListTile(
                  leading: const Icon(
                    Icons.volunteer_activism,
                    size: 26,
                    color: Color.fromARGB(255, 7, 121, 102),
                  ),
                  title: const Text(
                    "Your Donation",
                    style: TextStyle(fontSize: 17,
                            color: Colors.black,
                            fontWeight: FontWeight.w800,),
                  ),
                  subtitle: const Text(
                    "₹3,000",
                    style: TextStyle(fontSize: 17, color: Colors.black),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Card(
                color:  const Color.fromARGB(255, 95, 234, 201),
                child: ListTile(
                  leading: const Icon(
                    Icons.volunteer_activism,
                    size: 26,
                    color:Color.fromARGB(255, 7, 121, 102),
                  ),
                  title: const Text(
                    "Total Donations Raised",
                    style: TextStyle(fontSize: 17,
                            color: Colors.black,
                            fontWeight: FontWeight.w800,),
                  ),
                  subtitle: const Text(
                    "₹5,000",
                    style: TextStyle(fontSize: 17, color: Colors.black),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text("Rewards/Unlockables", style: TextStyle(fontSize: 20,color: Colors.white)),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Icon(Icons.card_giftcard, size: 40,),
                  Icon(Icons.emoji_events, size: 40),
                  Icon(Icons.star, size: 40),
                ],
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
