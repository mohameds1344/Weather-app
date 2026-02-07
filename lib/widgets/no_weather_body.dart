import 'package:flutter/material.dart';

class NoWeatherBody extends StatelessWidget {
  const NoWeatherBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xff1b1f4b), Color(0xff4b2ea6)],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Icon(
            Icons.cloud_outlined,
            size: 100,
            color: Colors.white.withOpacity(0.5),
          ),
          SizedBox(height: 24),
          const Text(
            "No Weather data",
            style: TextStyle(
              fontSize: 28,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          const Text(
            "Search for a city to get started",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
          SizedBox(height: 40),
          Icon(Icons.keyboard_arrow_down, color: Colors.white54, size: 30),
        ],
      ),
    );
  }
}
