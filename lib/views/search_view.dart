import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/get_weather_cubit.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/widgets/theme_manager.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {

    var condition = BlocProvider.of<GetWeatherCubit>(
      context,
    ).weatherModel?.weatherCondition;

    var themeColor = getThemeColor(condition);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Search City", style: TextStyle(color: Colors.white,
        fontWeight: FontWeight.bold)),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new_outlined, color: Colors.white),
        ),
      ),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              themeColor[800]!,
              themeColor[900]!

            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4,vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.white.withOpacity(0.2))
              ),
              child: TextField(
                onSubmitted: (value) async {
                  var getWeatherCubit = BlocProvider.of<GetWeatherCubit>(
                    context,
                  );
                  getWeatherCubit.getWeather(cityName: value);
                  Navigator.pop(context);
                },
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.all(
                    20
                  ),
                 
                  prefixIcon: Icon(Icons.search,color: Colors.white70,),
                  hintText: "Enter city name...",
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),

                  border: InputBorder.none,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
