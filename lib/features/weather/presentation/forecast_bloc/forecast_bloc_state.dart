part of 'forecast_bloc_bloc.dart';

abstract class ForecastBlocState extends Equatable {
  const ForecastBlocState();

  @override
  List<Object> get props => [];
}

class ForecastBlocInitial extends ForecastBlocState {}

class Forecastloadingstate extends ForecastBlocState{}

class ForecastSuccessState extends ForecastBlocState {
  final List<ForecastEntity> forecast;

  ForecastSuccessState(this.forecast);
  @override
  List<Object> get props => [forecast];
}

class ForecastErrorState extends ForecastBlocState {
  final String errormsg;

  ForecastErrorState({required this.errormsg});
  @override
  List<Object> get props => [errormsg];
}
