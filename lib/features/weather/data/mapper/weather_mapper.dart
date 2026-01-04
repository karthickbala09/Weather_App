import '../../domain/entities/weather_entity.dart';
import '../models/current_weatherModel.dart';

class WeatherMapper {
  static WeatherEntity toEntity(CurrentWeatherModelClass model) {
    return WeatherEntity(
      condition: model.weather.first.main,
      temperature: model.main.temp,
      city: model.name,
    );
  }
}
