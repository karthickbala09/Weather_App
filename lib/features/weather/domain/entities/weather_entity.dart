class WeatherEntity {
  final String city;
  final String condition; // Clouds, Rain, Clear
  final double temperature;

  WeatherEntity({
    required this.city,
    required this.condition,
    required this.temperature,
  });
}
