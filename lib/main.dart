import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/weather/domain/usecases/forecast_usecase.dart';
import 'package:weather_app/features/weather/presentation/forecast_bloc/forecast_bloc_bloc.dart';

import 'package:weather_app/features/weather/presentation/pages/Weather_mainScreen.dart';
import 'package:weather_app/features/weather/presentation/Bloc/bloc/weather_bloc_dart_bloc.dart';
import 'package:weather_app/features/weather/data/datasources/api_services.dart';
import 'package:weather_app/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather_by_city.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather_by_location.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) {
                final api = ApiServices();
                final repo = WeatherRepositoryImpl(api);

                return WeatherBlocDartBloc(
                  GetWeatherByCity(repo),
                  GetWeatherByLocation(repo),
                );
              },
              // create:()=>ForecastBlocBloc(forecastUsecase),
            ),
            BlocProvider(
              create: (_) {
                final api = ApiServices();
                final repo = WeatherRepositoryImpl(api);
                return ForecastBlocBloc(ForecastUsecase(repo));
              },
            ),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(useMaterial3: true),
            home: child,
          ),
        );
      },
      child: const WeatherMainscreen(),
    );
  }
}
