class ForcasteItemModel {
  final String date;
  final String conditionOfIcons;
  final String temp;
  final double? minTemp;
  final String chanceOfRain;
  final bool isActive;

  ForcasteItemModel({
    required this.date,
    required this.conditionOfIcons,
    required this.temp,
    this.minTemp,
    required this.chanceOfRain,
    this.isActive = false
  });
}
