import 'package:intl/intl.dart';

class WeatherModel {
  final String CityName;
  final String date;
  final String? image;
  final double temp;
  final double maxTemp;
  final double minTemp;
  final String weatherCondition;
  final List<HourModel> hourlyForecast;
  final List<ForecastDayModel> dailyForecast;
  final int? huimdity;
  final double? windSpeed;
  final double? uvIndexx;
  final double? visibility;

  WeatherModel({
    required this.CityName,
    required this.date,
    required this.image,
    required this.maxTemp,
    required this.minTemp,
    required this.temp,
    required this.weatherCondition,
    required this.hourlyForecast,
    required this.dailyForecast,
    this.huimdity,
    this.windSpeed,
    this.uvIndexx,
    this.visibility,
    
  });

  factory WeatherModel.fromJson(json) {
    var hoursJson = json['forecast']['forecastday'][0]['hour'] as List;

    List<HourModel> hourList = [];
    for (var e in hoursJson) {
      hourList.add(HourModel.fromJson(e));
    }

    var dailyJson = json['forecast']['forecastday'] as List;
    List<ForecastDayModel> dayList = [];
    for (var e in dailyJson) {
      dayList.add(ForecastDayModel.fromJson(e));
    }

    return WeatherModel(
      CityName: json['location']['name'],
      date: json['location']['localtime'],
      image: json['forecast']['forecastday'][0]['day']['condition']['icon'],
      maxTemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
      minTemp: json['forecast']['forecastday'][0]['day']['mintemp_c'],
      temp: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
      weatherCondition:
          json['forecast']['forecastday'][0]['day']['condition']['text'],
      hourlyForecast: hourList,
      dailyForecast: dayList,
      huimdity:json['current']['humidity'],
      windSpeed: json['current']['wind_kph'],
      uvIndexx: json['current']['uv'],
      visibility: json['current']['vis_km'],
    );
  }
}

class HourModel {
  final String time;
  final double temp;
  final String conditionl;
  final String chanceOfRain;

  HourModel({
    required this.time,
    required this.temp,
    required this.chanceOfRain,
    required this.conditionl,
  });

  factory HourModel.fromJson(json) {
    DateTime parsedTime = DateTime.parse(json['time']);
    String formattedTime = DateFormat('h a').format(parsedTime);
    return HourModel(
      time: formattedTime,
      temp: json['temp_c'],
      chanceOfRain: "${json['chance_of_rain']}",
      conditionl: json['condition']['text'],
    );
  }
}

class ForecastDayModel {
  final String date;
  final double maxTemp;
  final double minTemp;
  final String chanceOfRain;

  ForecastDayModel({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.chanceOfRain,
  });

  factory ForecastDayModel.fromJson(json) {
    return ForecastDayModel(
      date: json['date'],
      maxTemp: json['day']['maxtemp_c'],
      minTemp: json['day']['mintemp_c'],
      chanceOfRain: json['day']['daily_chance_of_rain'].toString(),
    );
  }
}
