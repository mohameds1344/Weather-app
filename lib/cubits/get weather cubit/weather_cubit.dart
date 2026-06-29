import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/weather_state.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit(this.weatherService) : super(WeatherInitial());

  WeatherService weatherService;
  WeatherModel? weatherModel;

  void getWeather({required String cityName}) async {
    emit(WeatherLoding());

    try {
      weatherModel = await weatherService.getCurrentWeather(cityName: cityName);
      emit(WeatherSuccess());
    } on Exception catch (e) {
      emit(WeatherFailure());
    }
  }
}

// class GetWeatherCubit extends Cubit<WeatherState> {
//   GetWeatherCubit() : super(WeatherInitialState());

//    WeatherModel? weatherModel;

//   getWeather({required String cityName}) async {
//     try {
//       weatherModel = await WeatherService(
//         Dio(),
//       ).getCurrentWeather(
//         cityName: cityName);
//       emit(WeatherLoadState(weatherModel!));
//     } catch (e) {
//       emit(WeatherFailureState());
//     }
//   }
// }
