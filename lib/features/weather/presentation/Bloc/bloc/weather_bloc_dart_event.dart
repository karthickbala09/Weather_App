part of 'weather_bloc_dart_bloc.dart';

abstract class WeatherBlocDartEvent extends Equatable {
  const WeatherBlocDartEvent();

  @override
  List<Object> get props => [];
}

//search by city name;
class FetchWeatherByCityEvent extends WeatherBlocDartEvent {
  final String city;

  FetchWeatherByCityEvent(this.city);

  List<Object> get props => [city];
}

class FetchWeatherByLocationEvent extends WeatherBlocDartEvent {
  final double lat;
  final double lon;

  FetchWeatherByLocationEvent(this.lat, this.lon);

  List<Object> get props => [lat, lon];
}

