import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:weather_app/core/errors/failure.dart';
import 'package:weather_app/features/weather/domain/entities/forecast_entity.dart';
import 'package:weather_app/features/weather/domain/usecases/forecast_usecase.dart';
part 'forecast_bloc_event.dart';
part 'forecast_bloc_state.dart';

class ForecastBlocBloc extends Bloc<ForecastBlocEvent, ForecastBlocState> {
  final ForecastUsecase forecastUsecase;
  ForecastBlocBloc(this.forecastUsecase) : super(ForecastBlocInitial()) {
    on<ForecastByCityEvent>((event, emit) async {
      emit(Forecastloadingstate());
      try {
        final List<ForecastEntity> forecast = await forecastUsecase.call(
          event.city,
        );
        emit(ForecastSuccessState(forecast));
      } catch (failure) {
  if (failure is NetworkFailure) {
    emit(ForecastErrorState(errormsg: failure.message));
  } else if (failure is CityNotFoundFailure) {
    emit(ForecastErrorState(errormsg: failure.message));
  } else {
    emit(ForecastErrorState(errormsg: "Unable to load forecast"));
  }
}

    });

    on<ForecastByLocationEvent>((event, emit) async {
      emit(Forecastloadingstate());
      try {
        final List<ForecastEntity> forecast = await forecastUsecase
            .callbyLocation(event.lat, event.lon);
        emit(ForecastSuccessState(forecast));
      } catch (failure) {
  if (failure is NetworkFailure) {
    emit(ForecastErrorState(errormsg: failure.message));
  } else if (failure is CityNotFoundFailure) {
    emit(ForecastErrorState(errormsg: failure.message));
  } else {
    emit(ForecastErrorState(errormsg: "Unable to load forecast"));
  }
}

    });
  }
}
