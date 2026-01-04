import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:weather_app/core/errors/exception.dart';
import 'package:weather_app/features/weather/data/models/Search_model.dart';
import 'package:weather_app/features/weather/data/models/current_weatherModel.dart';
import 'package:weather_app/features/weather/data/models/hour_weather_model.dart';

class ApiServices {
  final String apikey = "57a1f4b28a1e717f15cbc593dbb42b4e";
  final String baseurl = "https://api.openweathermap.org/data/2.5";
  final String geoUrl = "https://api.openweathermap.org/geo/1.0";

  /// 🌤 CURRENT WEATHER BY CITY
  Future<CurrentWeatherModelClass> getWeatherByCity(String city) async {
    final url =
        Uri.parse("$baseurl/weather?q=$city&appid=$apikey&units=metric");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return CurrentWeatherModelClass.fromJson(
          jsonDecode(response.body),
        );
      } else if (response.statusCode == 404) {
        throw CityNotFoundException();
      } else {
        throw ServerException();
      }
    } on SocketException {
      throw NetworkException();
    }
  }

  /// 🌍 CURRENT WEATHER BY LOCATION
  Future<CurrentWeatherModelClass> getWeatherByLocation(
    double lat,
    double lon,
  ) async {
    final url = Uri.parse(
      "$baseurl/weather?lat=$lat&lon=$lon&appid=$apikey&units=metric",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return CurrentWeatherModelClass.fromJson(
          jsonDecode(response.body),
        );
      } else {
        throw ServerException();
      }
    } on SocketException {
      throw NetworkException();
    }
  }

  /// ⏱ FORECAST (hour + day) BY CITY
  Future<Hourweathermodelclass> getForecastByCity(String city) async {
    final url =
        Uri.parse("$baseurl/forecast?q=$city&appid=$apikey&units=metric");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return Hourweathermodelclass.fromJson(
          jsonDecode(response.body),
        );
      } else if (response.statusCode == 404) {
        throw CityNotFoundException();
      } else {
        throw ServerException();
      }
    } on SocketException {
      throw NetworkException();
    }
  }

  /// ⏱ FORECAST (hour + day) BY LOCATION
  Future<Hourweathermodelclass> getForecastByLocation(
    double lat,
    double lon,
  ) async {
    final url = Uri.parse(
      "$baseurl/forecast?lat=$lat&lon=$lon&appid=$apikey&units=metric",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return Hourweathermodelclass.fromJson(
          jsonDecode(response.body),
        );
      } else {
        throw ServerException();
      }
    } on SocketException {
      throw NetworkException();
    }
  }

  /// 🕒 ONLY HOURLY WEATHER (WRAPPER METHOD ✅)
  /// 👉 internally same forecast API use pannum
  Future<Hourweathermodelclass> getHourWeather(String city) async {
    return await getForecastByCity(city);
  }

  /// 🔍 SEARCH CITY (optional)
  Future<List<SearchModelClass>> searchCity(String city) async {
    final url = Uri.parse(
      "$geoUrl/direct?q=$city&limit=5&appid=$apikey",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return searchModelClassFromJson(response.body);
      } else {
        throw ServerException();
      }
    } on SocketException {
      throw NetworkException();
    }
  }
}
