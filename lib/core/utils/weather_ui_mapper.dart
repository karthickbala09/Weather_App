import '../constants/app_colors.dart';
import 'package:weather_app/features/weather/domain/entities/weather_ui_entities.dart';

class WeatherUiMapper {
  static WeatherUiEntities map(String weatherMain) {
    final c = weatherMain.toLowerCase().trim();

    switch (c) {
      /// ☀️ CLEAR
      case "clear":
        return WeatherUiEntities(
          background: AppColors.sunnyGradient,
          lottiAssest: "assets/animation/clear.json",
          cond: "Clear",
        );

      /// ☁️ CLOUDS
      case "clouds":
        return WeatherUiEntities(
          background: AppColors.cloudyGradient,
          lottiAssest: "assets/animation/cloudy.json",
          cond: "Cloudy",
        );

      /// 🌧️ RAIN / DRIZZLE
      case "rain":
      case "drizzle":
        return WeatherUiEntities(
          background: AppColors.rainyGradient,
          lottiAssest: "assets/animation/Rainy.json",
          cond: "Rain",
        );

      /// ⛈️ THUNDERSTORM
      case "thunderstorm":
        return WeatherUiEntities(
          background: AppColors.thunderGradient,
          lottiAssest: "assets/animation/thunder.json",
          cond: "Thunderstorm",
        );

      /// ❄️ SNOW
      case "snow":
        return WeatherUiEntities(
          background: AppColors.snowGradient,
          lottiAssest: "assets/animation/ssnow.json",
          cond: "Snow",
        );

      /// 🌫️ FOG / MIST / HAZE / SMOKE / DUST
      case "mist":
      case "fog":
      case "haze":
      case "smoke":
      case "dust":
        return WeatherUiEntities(
          background: AppColors.fogGradient,
          lottiAssest: "assets/animation/fog.json",
          cond: "Fog",
        );

      /// 🌬️ WIND / SQUALL
      case "wind":
      case "squall":
        return WeatherUiEntities(
          background: AppColors.windGradient,
          lottiAssest: "assets/animation/Wind.json",
          cond: "Wind",
        );

      /// 🌪️ EXTREME
      case "tornado":
      case "ash":
      case "sand":
        return WeatherUiEntities(
          background: AppColors.thunderGradient,
          lottiAssest: "assets/animation/windyicon.json",
          cond: "Extreme",
        );

      /// ❓ DEFAULT (SAFE FALLBACK)
      default:
        return WeatherUiEntities(
          background: AppColors.gradientcolor,
          lottiAssest: "assets/animation/cloudy.json",
          cond: weatherMain,
        );
    }
  }
}
