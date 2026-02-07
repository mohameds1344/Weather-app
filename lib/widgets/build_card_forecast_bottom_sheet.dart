import 'package:flutter/material.dart';
import 'package:weather_app/models/forcaste_item_model.dart';
import 'package:weather_app/widgets/theme_manager.dart';

class BuildForecastCard extends StatelessWidget {
  BuildForecastCard({
    super.key,
    required this.displayData,
    required this.isNow,
  });

  final ForcasteItemModel displayData;
  bool isNow = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: BoxDecoration(
        color: isNow ? const Color(0xff48319D) : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: isNow
            ? [const BoxShadow(color: Colors.black26, blurRadius: 10)]
            : [],
      ),
      child: Column(
        children: [
          Text(
            displayData.date,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Icon(
            getWeatherIcon(displayData.conditionOfIcons),
            color: Colors.white,
            size: 28,
          ),
          const SizedBox(height: 4),
          Text(
            "${displayData.chanceOfRain}%",
            style: const TextStyle(
              color: Color(0xff40CBD8),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "${displayData.temp}°",
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
        ],
      ),
    );
  }
}
