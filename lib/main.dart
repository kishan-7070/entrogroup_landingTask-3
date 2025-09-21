import 'package:flutter/material.dart';

void main() {
  runApp(const EntrogroupApp());
}

class EntrogroupApp extends StatelessWidget {
  const EntrogroupApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Entrogroup and Company',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LandingPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section
            Container(
              padding: const EdgeInsets.all(30),
              width: double.infinity,
              color: Colors.blue[700],
              child: Column(
                children: [
                  const Text(
                    "Entrogroup and Company",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Innovating the Future of Business",
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blue,
                      padding:
                          const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                    onPressed: () {},
                    child: const Text("Get Started"),
                  )
                ],
              ),
            ),

            // About Us
            sectionTitle("About Us"),
            sectionText(
                "At Entrogroup and Company, we deliver cutting-edge solutions to help businesses grow in the digital age. Our expertise spans across web, mobile, and cloud technologies."),

            // Services
            sectionTitle("Our Services"),
            serviceCard("Web Solutions",
                "Modern websites and web applications tailored to your needs."),
            serviceCard("Mobile Applications",
                "Seamless mobile apps for Android and iOS platforms."),
            serviceCard("Cloud Integration",
                "Scalable and secure cloud services to empower your business."),

            // Contact Us
            sectionTitle("Contact Us"),
            sectionText("Email: info@entrogroup.com\nPhone: +91 9876543210"),

            // Footer
            Container(
              color: Colors.black,
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              child: const Text(
                "© 2025 Entrogroup and Company. All rights reserved.",
                style: TextStyle(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget sectionText(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, color: Colors.black87),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget serviceCard(String title, String desc) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
