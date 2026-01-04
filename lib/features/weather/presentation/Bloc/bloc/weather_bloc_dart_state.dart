part of 'weather_bloc_dart_bloc.dart';

abstract class WeatherBlocDartState extends Equatable {
  const WeatherBlocDartState();

  @override
  List<Object> get props => [];
}

class WeatherInitialstate extends WeatherBlocDartState {}

class WeatherLoadingstate extends WeatherBlocDartState {}

 
class WeatherSuccessstate extends WeatherBlocDartState {
  final WeatherUiEntities ui;
  final double temperature;
  final String city;

  WeatherSuccessstate({
    required this.ui,
    required this.temperature,
    required this.city,
  });

  @override
  List<Object> get props => [ui,temperature,city];
}

class WeatherErrorstate extends WeatherBlocDartState {
  final String errormsg;

  WeatherErrorstate({required this.errormsg});

  List<Object> get props => [errormsg];
}
