import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

/// Fetches real current weather + 5-day forecast from OpenWeatherMap.
/// Free tier: https://openweathermap.org/api (1,000 calls/day, no card).
class WeatherService {
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  /// Current weather for a given lat/lon.
  static Future<CurrentWeather> getCurrentWeather({
    required double lat,
    required double lon,
  }) async {
    final url = Uri.parse(
      '$_baseUrl/weather?lat=$lat&lon=$lon&appid=${ApiConfig.openWeatherApiKey}&units=metric',
    );

    final response = await http.get(url);

    if (response.statusCode == 401) {
      throw Exception(
        'Invalid or inactive API key. New keys can take up to 2 hours '
        'to activate after signup — check api_config.dart.',
      );
    }
    if (response.statusCode != 200) {
      throw Exception('Failed to load weather (${response.statusCode})');
    }

    final data = jsonDecode(response.body);
    return CurrentWeather.fromJson(data);
  }

  /// 5-day / 3-hour-step forecast, condensed into one entry per day.
  static Future<List<DailyForecast>> getForecast({
    required double lat,
    required double lon,
  }) async {
    final url = Uri.parse(
      '$_baseUrl/forecast?lat=$lat&lon=$lon&appid=${ApiConfig.openWeatherApiKey}&units=metric',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load forecast (${response.statusCode})');
    }

    final data = jsonDecode(response.body);
    final List<dynamic> list = data['list'];

    // OpenWeather's free forecast endpoint returns 3-hour steps for 5 days.
    // Group by calendar day and take the midday (12:00) reading as a
    // representative daily forecast.
    final Map<String, dynamic> byDay = {};
    for (final entry in list) {
      final dateTime = entry['dt_txt'] as String; // e.g. "2026-06-23 12:00:00"
      final day = dateTime.split(' ')[0];
      final hour = dateTime.split(' ')[1];
      if (hour == '12:00:00' || !byDay.containsKey(day)) {
        byDay[day] = entry;
      }
    }

    return byDay.entries
        .take(5)
        .map((e) => DailyForecast.fromJson(e.key, e.value))
        .toList();
  }
}

class CurrentWeather {
  final String cityName;
  final double tempC;
  final double feelsLikeC;
  final int humidity;
  final double windSpeedMs;
  final String condition; // e.g. "Clouds", "Rain"
  final String description; // e.g. "light rain"
  final String iconCode;
  final int rainChancePercent; // approximated from condition for free tier

  CurrentWeather({
    required this.cityName,
    required this.tempC,
    required this.feelsLikeC,
    required this.humidity,
    required this.windSpeedMs,
    required this.condition,
    required this.description,
    required this.iconCode,
    required this.rainChancePercent,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    final weather = (json['weather'] as List).first;
    final condition = weather['main'] as String;
    return CurrentWeather(
      cityName: json['name'] ?? 'Your location',
      tempC: (json['main']['temp'] as num).toDouble(),
      feelsLikeC: (json['main']['feels_like'] as num).toDouble(),
      humidity: json['main']['humidity'] as int,
      windSpeedMs: (json['wind']['speed'] as num).toDouble(),
      condition: condition,
      description: weather['description'] as String,
      iconCode: weather['icon'] as String,
      rainChancePercent: _estimateRainChance(condition),
    );
  }

  static int _estimateRainChance(String condition) {
    switch (condition) {
      case 'Rain':
      case 'Thunderstorm':
        return 90;
      case 'Drizzle':
        return 60;
      case 'Clouds':
        return 25;
      default:
        return 5;
    }
  }
}

class DailyForecast {
  final DateTime date;
  final double tempC;
  final String condition;
  final String iconCode;

  DailyForecast({
    required this.date,
    required this.tempC,
    required this.condition,
    required this.iconCode,
  });

  factory DailyForecast.fromJson(String dayString, Map<String, dynamic> json) {
    final weather = (json['weather'] as List).first;
    return DailyForecast(
      date: DateTime.parse(dayString),
      tempC: (json['main']['temp'] as num).toDouble(),
      condition: weather['main'] as String,
      iconCode: weather['icon'] as String,
    );
  }
}

/// Maps OpenWeather condition names to emoji, since we're using an
/// emoji-based icon system throughout the rest of the app rather than
/// downloading OpenWeather's own icon images.
String weatherEmoji(String condition) {
  switch (condition) {
    case 'Clear':
      return '☀️';
    case 'Clouds':
      return '⛅';
    case 'Rain':
      return '🌧️';
    case 'Drizzle':
      return '🌦️';
    case 'Thunderstorm':
      return '⛈️';
    case 'Snow':
      return '❄️';
    case 'Mist':
    case 'Fog':
    case 'Haze':
      return '🌫️';
    default:
      return '🌤️';
  }
}