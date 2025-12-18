import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weather_flutter/constants.dart';
import 'package:weather_flutter/models.dart';
import 'package:weather_flutter/forecast_model.dart';
class DataService {
  Future<WeatherResponse> getWeather(String city) async {
    /// api.openweathermap.org/data/2.5/weather?q={city name}&appid={API key}
    final queryParameters = {
      'q': city,
      'appid': Constants.apiKey,
      'units': 'metric'
    };

    final uri = Uri.https(
        'api.openweathermap.org', '/data/2.5/weather',
         queryParameters);

    final response = await http.get(uri);

   // print(response.body);
     if (response.statusCode != 200) {
      throw Exception('Failed to load weather data');
    }

    final json = jsonDecode(response.body);
    return WeatherResponse.fromJson(json);
  }

 Future<List<ForecastItem>> getForecast(String city) async {
    final uri = Uri.https(
      'api.openweathermap.org',
      '/data/2.5/forecast',
      {
        'q': city,
        'appid': Constants.apiKey,
        'units': 'metric',
      },
    );

     final response = await http.get(uri);

  if (response.statusCode != 200) {
    throw Exception('Failed to load forecast data');
  }

  final json = jsonDecode(response.body);
  final List list = json['list'];

  return list
      .where((item) => item['dt_txt'].contains('12:00:00'))
      .map((item) => ForecastItem.fromJson(item))
      .toList();
}
}
