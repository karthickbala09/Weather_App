import 'package:weather_app/features/weather/domain/entities/forecast_entity.dart';

import '../entities/weather_entity.dart';

abstract class WeatherRepository {
  Future<WeatherEntity> getWeatherByCity(String city);
  Future<WeatherEntity> getWeatherByLocation(double lat, double lon);
  Future<List<ForecastEntity>> getforecastbycity(String city);
  Future<List<ForecastEntity>> getforecastbylocation(double lat, double lon);
}
