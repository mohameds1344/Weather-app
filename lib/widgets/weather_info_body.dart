import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/get_weather_cubit.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/widgets/theme_manager.dart';

class WeatherInfoBody extends StatelessWidget {
  const WeatherInfoBody({super.key});

  @override
  Widget build(BuildContext context) {
    WeatherModel weatherModel = BlocProvider.of<GetWeatherCubit>(
      context,
    ).weatherModel!;

    MaterialColor themeColor = getThemeColor(weatherModel.weatherCondition);
    bool isSunny =
        weatherModel.weatherCondition.toLowerCase().contains("sun") ||
        weatherModel.weatherCondition.toLowerCase().contains("clear");

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            isSunny ? themeColor[400]! : themeColor[800]!,
            isSunny ? themeColor[600]! : themeColor[900]!,
          ],
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 50),
          Icon(
            getWeatherIcon(weatherModel.weatherCondition),
            size: 80,
            color: weatherModel.weatherCondition.contains("Sunny")
                ? Colors.yellow
                : Colors.white,
          ),

          const SizedBox(height: 10),
          Text(
            weatherModel.CityName,
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing:1.2,
            ),
          ),

          Text(
            "${weatherModel.temp.round()}°",
            style: TextStyle(
              fontSize: 100,
              color: Colors.white,
              fontWeight: FontWeight.w200,
            ),
          ),
          Text(
            weatherModel.weatherCondition,
            style: TextStyle(
              fontSize: 24,
              color: Colors.white.withOpacity(0.8),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text(
            "H: ${weatherModel.maxTemp.round()}° | L: ${weatherModel.minTemp.round()}° ",
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.w400,
            ),
          ),
          Spacer(),
          Image.asset("assets/House.png", 
          ),
        ],
      ),
    );
  }
}
