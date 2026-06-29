abstract class WeatherState {}


class WeatherInitial extends WeatherState{}
class WeatherLoding extends WeatherState {}

class WeatherSuccess extends WeatherState {}

class WeatherFailure extends WeatherState {}

// class WeatherState {}

// class WeatherInitialState extends WeatherState {}

// class WeatherLoadState extends WeatherState {
//   final WeatherModel weatherModel;

//   WeatherLoadState(this.weatherModel);
// }

// class WeatherFailureState extends WeatherState {}
