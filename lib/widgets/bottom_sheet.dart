import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:weather_app/models/forcaste_item_model.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/widgets/build_card_forecast_bottom_sheet.dart';
import 'package:weather_app/widgets/build_detail_card_forecast.dart';

class ForecastSheet extends StatefulWidget {
  const ForecastSheet({super.key, required this.weatherModel});
  final WeatherModel? weatherModel;

  @override
  State<ForecastSheet> createState() => _ForecastSheetState();
}

class _ForecastSheetState extends State<ForecastSheet> {
  bool isHourly = true;
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.30,
      maxChildSize: 0.60,
      builder: (context, scrollController) {
        return ClipRRect(
          borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(50)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(50),
                ),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    Container(
                      width: 50,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    widget.weatherModel == null
                        ? EmptySheetView()
                        : _BuildForecastView(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // (Hourly/Weekly)
  Widget _buildTablForecast(String label, {required bool isActive}) {
    return Text(
      label,
      style: TextStyle(
        color: isActive ? Colors.white : Colors.white38,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    );
  }

  Widget _BuildForecastView() {
    return Column(
      children: [
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => setState(() => isHourly = true),
                child: _buildTablForecast(
                  "Hourly Forecast",
                  isActive: isHourly,
                ),
              ),
              GestureDetector(
                onTap: () => setState(() => isHourly = false),
                child: _buildTablForecast(
                  "Daily Forecast",
                  isActive: !isHourly,
                ),
              ),
            ],
          ),
        ),
        const Divider(color: Colors.white12, height: 30),

        SizedBox(
          height: 160,
          child: ListView.builder(
            clipBehavior: Clip.none,
            shrinkWrap: true,
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: isHourly
                ? widget.weatherModel!.hourlyForecast.length
                : widget.weatherModel!.dailyForecast.length,
            itemBuilder: (context, index) {
              ForcasteItemModel displayData;

              if (isHourly) {
                var hour = widget.weatherModel!.hourlyForecast[index];
                displayData = ForcasteItemModel(
                  date: hour.time,
                  conditionOfIcons: hour.conditionl,
                  temp: hour.temp.toString(),
                  chanceOfRain: hour.chanceOfRain,
                );
              } else {
                var day = widget.weatherModel!.dailyForecast[index];
                displayData = ForcasteItemModel(
                  date: day.date.substring(5),
                  conditionOfIcons: day.chanceOfRain,
                  temp: day.maxTemp.round().toString(),
                  chanceOfRain: day.chanceOfRain,
                  minTemp: day.minTemp,
                );
              }
              return BuildForecastCard(
                displayData: displayData,
                isNow: isHourly && index == DateTime.now().hour,
              );
            },
          ),
        ),
        // const Divider(
        //   thickness: 3,

        //   color: Colors.white12, height: 40),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              Row(
                children: [
                  WeatherDetailCard(
                    title: "Humidity",
                    value: "${widget.weatherModel?.huimdity ?? 0}%",
                    icon: Icons.water_drop_outlined,
                  ),
                  const SizedBox(width: 12),
                  WeatherDetailCard(
                    title: "UV Index",
                    value: "${widget.weatherModel?.uvIndexx?.toInt() ?? 0}",
                    icon: Icons.wb_sunny_outlined,
                  ),
                ],
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  WeatherDetailCard(
                    title: "Wind Speed",
                    value: "${widget.weatherModel?.windSpeed ?? 0} km/h",
                    icon: Icons.air_rounded,
                  ),
                  const SizedBox(width: 12),
                   WeatherDetailCard(
                    title: "Visibility",
                    value: "${widget.weatherModel?.visibility ?? 0} km",
                    icon: Icons.remove_red_eye_outlined,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}

class EmptySheetView extends StatelessWidget {
  const EmptySheetView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          Icons.cloud_off_rounded,
          size: 100,
          color: Colors.white.withOpacity(0.1),
        ),
        SizedBox(height: 20),
        Text(
          "Looking for the forecast?",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10),
        Text(
          "Please search for a city first to see the hourly and weekly updates.",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14),
        ),
      ],
    );
  }
}
