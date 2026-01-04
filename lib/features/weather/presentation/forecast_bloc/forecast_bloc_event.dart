part of 'forecast_bloc_bloc.dart';

abstract class ForecastBlocEvent extends Equatable {
  const ForecastBlocEvent();

  @override
  List<Object> get props => [];
}

class ForecastByCityEvent extends ForecastBlocEvent {
  final String city;

  ForecastByCityEvent(this.city);

  List<Object> get props => [city];
}

class ForecastByLocationEvent extends ForecastBlocEvent {
  final double lat;
  final double lon;

  ForecastByLocationEvent(this.lat, this.lon);
   List<Object> get props => [lat,lon];
}
