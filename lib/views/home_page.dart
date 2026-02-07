import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/get_weather_states.dart'
    show WeatherState, WeatherInitialState, WeatherLoadState;
import 'package:weather_app/views/error_view.dart';
import 'package:weather_app/views/search_view.dart';
import 'package:weather_app/widgets/custom_bottom_nav_bar.dart'
    show customBottomWidget;
import 'package:weather_app/widgets/bottom_sheet.dart';
import 'package:weather_app/widgets/no_weather_body.dart';
import 'package:weather_app/widgets/weather_info_body.dart';

final List<Widget> _page = <Widget>[weatherWeget()];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  void onTapped(int index) {
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const SearchView()),
      );
      return;
    }

    if (index == 2) {
      var cubit = BlocProvider.of<GetWeatherCubit>(context);

      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (_) => ForecastSheet(weatherModel: cubit.weatherModel),
      );

      return;
    }

    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: _page.elementAt(selectedIndex),
      bottomNavigationBar: customBottomWidget(
        selectedIndex: selectedIndex,
        onItemTapped: onTapped,
      ),
    );
  }
}

class weatherWeget extends StatelessWidget {
  const weatherWeget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetWeatherCubit, WeatherState>(
      builder: (context, state) {
        if (state is WeatherInitialState) {
          return NoWeatherBody();
        } else if (state is WeatherLoadState) {
          return WeatherInfoBody();
        } else {
          return ErrorView();
        }
      },
    );
  }
}
