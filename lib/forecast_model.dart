class ForecastItem {
  final DateTime date;
  final double temperature;
  final String description;
  final String icon;

  ForecastItem({
    required this.date,
    required this.temperature,
    required this.description,
    required this.icon,
  });
  String get day {
    return ["Sun","Mon","Tue","Wed","Thu","Fri","Sat"][date.weekday % 7];
  }

  

  factory ForecastItem.fromJson(Map<String, dynamic> json) {
    return ForecastItem(
      date: DateTime.fromMillisecondsSinceEpoch(json['dt'] * 1000),
      temperature: json['main']['temp'].toDouble(),
      description: json['weather'][0]['description'],
      icon: json['weather'][0]['icon'],
    );
  }

  String get iconUrl =>
      'https://openweathermap.org/img/wn/$icon@2x.png';
}
