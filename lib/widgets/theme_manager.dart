import 'package:flutter/material.dart';


MaterialColor getThemeColor(String? condition) {
  if (condition == null) return Colors.blue;

  final c = condition.toLowerCase();

  if (c.contains("sunny") || c.contains("clear")) {
    return Colors.lightBlue;
  }

  if (c.contains("thunder") || c.contains("storm")) {
    return Colors.deepPurple;
  }

  if (c.contains("cloudy") || c.contains("overcast")) {
    return Colors.blueGrey;
  }

  if (c.contains("rain") || c.contains("drizzle")) {
    return Colors.indigo;
  }

  if (c.contains("snow") || c.contains("ice")) {
    return Colors.cyan;
  }

  return Colors.blue;
}

IconData getWeatherIcon(String? condition) {
  if (condition == null) return Icons.wb_cloudy_outlined;
  final c = condition.toLowerCase();

  if (c.contains("sun") || c.contains("clear")) return Icons.wb_sunny_rounded;
  if (c.contains("cloud")) return Icons.cloud_rounded;
  if (c.contains("rain") || c.contains("drizzle") || c.contains("shower"))
    return Icons.umbrella_rounded;
  if (c.contains("thunder")) return Icons.thunderstorm_rounded;
  if (c.contains("snow") || c.contains("ice")) return Icons.ac_unit_rounded;
  if (c.contains("mist") || c.contains("fog")) return Icons.cloud_queue_rounded;

  return Icons.wb_cloudy_outlined;
}
