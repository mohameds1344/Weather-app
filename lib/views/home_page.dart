import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/weather_cubit.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/weather_state.dart'
    show
        WeatherFailure,
        WeatherInitial,
        WeatherInitialState,
        WeatherLoadState,
        WeatherState,
        WeatherSuccess;
import 'package:weather_app/views/error_view.dart';
import 'package:weather_app/views/search_view.dart';
import 'package:weather_app/widgets/custom_bottom_nav_bar.dart'
    show customBottomWidget;
import 'package:weather_app/widgets/bottom_sheet.dart';
import 'package:weather_app/widgets/no_weather_body.dart';
import 'package:weather_app/widgets/weather_info_body.dart';

final List<Widget> _page = <Widget>[WeatherWidget()];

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
      var cubit = BlocProvider.of<WeatherCubit>(context);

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
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: customBottomWidget(
          selectedIndex: selectedIndex,
          onItemTapped: onTapped,
        ),
      ),
    );
  }
}

class WeatherWidget extends StatelessWidget {
  const WeatherWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherCubit, WeatherState>(
      builder: (context, state) {
        if (state is WeatherInitial) {
          return NoWeatherBody();
        } else if (state is WeatherSuccess) {
          return WeatherInfoBody();
        } else if (state is WeatherFailure) {
          return ErrorView();
        } else
          return Center(child: CircularProgressIndicator(),);
      },
    );
  }
}
