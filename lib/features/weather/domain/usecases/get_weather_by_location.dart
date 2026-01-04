import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

class GetWeatherByLocation {
  final WeatherRepository repository;

  GetWeatherByLocation(this.repository);

  Future<WeatherEntity> call(double lat, double lon) {
    return repository.getWeatherByLocation(lat, lon);
  }
}