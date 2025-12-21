import 'package:flutter/material.dart';
import 'date.dart';
import 'planet_date.dart';

class PlanetDetails extends StatelessWidget {
  final Planet planet;

  const PlanetDetails({super.key, required this.planet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0E0E0E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          planet.name,
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            Image.asset(
              planet.image,
              height: 300,
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                planet.description,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
            ),

            info("Diameter", planet.diameter),
            info("Mass", planet.mass),
            info("Distance", planet.distance),
            info("Temperature", planet.surfaceTemperature),
            info("Length of Day", planet.lengthOfDay),
          ],
        ),
      ),
    );
  }
}

Widget info(String title, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: Colors.white54)),
        Text(value, style: const TextStyle(color: Colors.white)),
      ],
    ),
  );
}
