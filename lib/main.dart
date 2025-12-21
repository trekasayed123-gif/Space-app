import 'package:flutter/material.dart';

import 'home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        bottomNavigationBar: Builder(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                height: 55,
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => Home())),

                  icon: const Icon(Icons.arrow_right, size: 30),
                  label: const Text(
                    'Explore',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffEE403D),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),
            );
          },
        ),

        backgroundColor: Color(0xff0E0E0E),
        body: Stack(
          children: [
            Container(
              height: 972,
              width: 449,
              child: Image.asset(
                "asset/image/cccebacc1ae7febd0f042b68b08d2054cf466c07.png",
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Explore The Universe",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 48,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
