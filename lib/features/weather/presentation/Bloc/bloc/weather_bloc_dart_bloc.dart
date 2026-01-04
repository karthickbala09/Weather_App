import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:weather_app/core/errors/failure.dart';
import 'package:weather_app/core/utils/weather_ui_mapper.dart';
import 'package:weather_app/features/weather/domain/entities/weather_ui_entities.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather_by_city.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather_by_location.dart';

part 'weather_bloc_dart_event.dart';
part 'weather_bloc_dart_state.dart';
class WeatherBlocDartBloc
    extends Bloc<WeatherBlocDartEvent, WeatherBlocDartState> {

  final GetWeatherByCity _getWeatherByCity;
  final GetWeatherByLocation _getWeatherByLocation;

  WeatherBlocDartBloc(
    this._getWeatherByCity,
    this._getWeatherByLocation,
  ) : super(WeatherLoadingstate()) {

    /// 🔍 WEATHER BY CITY
    on<FetchWeatherByCityEvent>((event, emit) async {
      emit(WeatherLoadingstate());
      try {
        final weather = await _getWeatherByCity(event.city);
        final ui = WeatherUiMapper.map(weather.condition);

        emit(
          WeatherSuccessstate(
            ui: ui,
            temperature: weather.temperature,
            city: weather.city,
          ),
        );
      } catch (failure) {
        emit(_mapFailureToState(failure));
      }
    });

    /// 📍 WEATHER BY LOCATION
    on<FetchWeatherByLocationEvent>((event, emit) async {
      emit(WeatherLoadingstate());
      try {
        final weather =
            await _getWeatherByLocation(event.lat, event.lon);
        final ui = WeatherUiMapper.map(weather.condition);

        emit(
          WeatherSuccessstate(
            ui: ui,
            temperature: weather.temperature,
            city: weather.city,
          ),
        );
      } catch (failure) {
        emit(_mapFailureToState(failure));
      }
    });
  }

  /// 🔴 Centralized error handling
  WeatherErrorstate _mapFailureToState(dynamic failure) {
    if (failure is NetworkFailure) {
      return WeatherErrorstate(errormsg: failure.message);
    } else if (failure is CityNotFoundFailure) {
      return WeatherErrorstate(errormsg: failure.message);
    } else if (failure is ServerFailure) {
      return WeatherErrorstate(errormsg: failure.message);
    } else {
      return  WeatherErrorstate(
        errormsg: "Something went wrong",
      );
    }
  }
}
