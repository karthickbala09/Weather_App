import 'dart:io';

import 'package:weather_app/core/errors/exception.dart';
import 'package:weather_app/core/errors/failure.dart';
import 'package:weather_app/features/weather/data/mapper/fore_cast_mapper.dart';
import 'package:weather_app/features/weather/data/mapper/weather_mapper.dart';
import 'package:weather_app/features/weather/domain/entities/forecast_entity.dart';

import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/api_services.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final ApiServices apiServices;

  WeatherRepositoryImpl(this.apiServices);

  @override
  Future<WeatherEntity> getWeatherByCity(String city) async {
    try {
      final model = await apiServices.getWeatherByCity(city);
      return WeatherMapper.toEntity(model);
    } on SocketException {
      throw const NetworkFailure();
    } on CityNotFoundException {
      throw const CityNotFoundFailure();
    } catch (_) {
      throw const ServerFailure();
    }
  }

  @override
  Future<WeatherEntity> getWeatherByLocation(double lat, double lon) async {
    try {
      final model = await apiServices.getWeatherByLocation(lat, lon);
      return WeatherEntity(
        city: model.name,
        condition: model.weather[0].main,
        temperature: model.main.temp,
      );
    } on SocketException {
      throw const NetworkFailure();
    } catch (_) {
      throw const ServerFailure();
    }
  }

  /// 🌤 Forecast by city
  Future<List<ForecastEntity>> getforecastbycity(String city) async {
    try {
      final model = await apiServices.getHourWeather(city);
      return ForecastMapper.mapToEntity(model.list);
    } on SocketException {
      throw const NetworkFailure();
    } on CityNotFoundException {
      throw const CityNotFoundFailure();
    } catch (_) {
      throw const ServerFailure();
    }
  }

  /// 📍 Forecast by location
  Future<List<ForecastEntity>> getforecastbylocation(
    double lat,
    double lon,
  ) async {
    try {
      final model = await apiServices.getForecastByLocation(lat, lon);
      return ForecastMapper.mapToEntity(model.list);
    } on SocketException {
      throw const NetworkFailure();
    } catch (_) {
      throw const ServerFailure();
    }
  }
}
