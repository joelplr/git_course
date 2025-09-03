import 'package:flutter/material.dart';
import 'about.dart';
import 'contact.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Portfolio")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/images/profile.jpg"), // add image later
            ),
            SizedBox(height: 20),
            Text("Your Name",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("Flutter Developer | Tech Enthusiast",
                style: TextStyle(fontSize: 16, color: Colors.grey)),

            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (ctx) => const AboutPage()),
                );
              },
              child: Text("Go to About Page"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (ctx) => const ContactPage()),
                );
              },
              child: Text("Go to Contact Page"),
            ),
          ],
        ),
      ),
    );
  }
}
