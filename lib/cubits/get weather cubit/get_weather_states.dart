import 'package:weather_app/models/weather_model.dart';

class WeatherState {}

class WeatherInitialState extends WeatherState {}

class WeatherLoadState extends WeatherState {
  final WeatherModel weatherModel;

  WeatherLoadState(this.weatherModel);
}

class WeatherFailureState extends WeatherState {}
