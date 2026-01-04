import 'package:weather_app/features/weather/data/models/hour_weather_model.dart';
import 'package:weather_app/features/weather/domain/entities/forecast_entity.dart';

class ForecastMapper {
  static List<ForecastEntity> mapToEntity(
    List<ListElement> list,
  ) {
    return list.map((item) {
      return ForecastEntity(
        item.dtTxt, // DateTime
        _mapIcon(item.weather[0].icon), // FULL URL
        item.main.temp, // double (°C)
      );
    }).toList();
  }

  /// 🔗 ICON URL BUILDER (SAFE & CLEAN)
  static String _mapIcon(String iconCode) {
    return "https://openweathermap.org/img/wn/$iconCode@2x.png";
  }
}
