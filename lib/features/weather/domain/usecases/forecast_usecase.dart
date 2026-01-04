import 'package:weather_app/features/weather/domain/entities/forecast_entity.dart';
import 'package:weather_app/features/weather/domain/repositories/weather_repository.dart';

class ForecastUsecase {
  final WeatherRepository _repository;

  ForecastUsecase(this._repository);

  Future<List<ForecastEntity>> call(String city) {
    return _repository.getforecastbycity(city);
  }

  Future<List<ForecastEntity>> callbyLocation(double lat, double lon) {
    return _repository.getforecastbylocation(lat, lon);
  }
}
