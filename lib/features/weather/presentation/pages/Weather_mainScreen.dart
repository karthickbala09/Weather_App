import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:weather_app/core/constants/app_textstyle.dart';
import 'package:weather_app/core/network/location_service.dart';

import 'package:weather_app/features/weather/presentation/Bloc/bloc/weather_bloc_dart_bloc.dart';
import 'package:weather_app/features/weather/presentation/forecast_bloc/forecast_bloc_bloc.dart';
import 'package:weather_app/features/weather/presentation/widgets/bottom_glass.dart';
import 'package:weather_app/features/weather/presentation/widgets/day_glass.dart';
import 'package:weather_app/features/weather/presentation/widgets/lottie_icon.dart';
import 'package:weather_app/features/weather/presentation/widgets/search_bar.dart';

class WeatherMainscreen extends StatefulWidget {
  const WeatherMainscreen({super.key});

  @override
  State<WeatherMainscreen> createState() => _WeatherMainscreenState();
}

class _WeatherMainscreenState extends State<WeatherMainscreen> {
  final TextEditingController _searchController = TextEditingController();

  /// ✅ Cache last successful states (KEY FIX)
  WeatherSuccessstate? _lastWeatherSuccess;
  ForecastSuccessState? _lastForecastSuccess;

  @override
  void initState() {
    super.initState();
    _loadByLocation();
  }

  /// 📍 LOAD WEATHER BY LOCATION
  Future<void> _loadByLocation() async {
    final allowed = await Locationservice.requestpermission();
    if (!allowed) return;

    final pos = await Locationservice.getCurrentLocation();

    context.read<WeatherBlocDartBloc>().add(
          FetchWeatherByLocationEvent(pos.latitude, pos.longitude),
        );

    context.read<ForecastBlocBloc>().add(
          ForecastByLocationEvent(pos.latitude, pos.longitude),
        );
  }

  /// 🔍 SEARCH WEATHER
  void _onSearch() {
    final city = _searchController.text.trim();
    if (city.isEmpty) return;

    context.read<WeatherBlocDartBloc>().add(
          FetchWeatherByCityEvent(city),
        );

    context.read<ForecastBlocBloc>().add(
          ForecastByCityEvent(city),
        );

    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: MultiBlocListener(
          listeners: [
            /// 🌤 WEATHER ERRORS → SNACKBAR ONLY
            BlocListener<WeatherBlocDartBloc, WeatherBlocDartState>(
              listener: (context, state) {
                if (state is WeatherErrorstate) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(state.errormsg),
                        backgroundColor: Colors.black,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                }
              },
            ),

            /// ⏱ FORECAST ERRORS → SNACKBAR ONLY
            BlocListener<ForecastBlocBloc, ForecastBlocState>(
              listener: (context, state) {
                if (state is ForecastSuccessState) {
                  _lastForecastSuccess = state;
                }

                if (state is ForecastErrorState) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(state.errormsg),
                        backgroundColor: Colors.black,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                }
              },
            ),
          ],

          /// 🔽 MAIN WEATHER UI
          child: BlocBuilder<WeatherBlocDartBloc, WeatherBlocDartState>(
            builder: (context, state) {
              /// 🟢 SUCCESS → SAVE + SHOW
              if (state is WeatherSuccessstate) {
                _lastWeatherSuccess = state;
                return _buildWeatherUI(state);
              }

              /// 🔴 ERROR → KEEP LAST UI (NO WHITE SCREEN)
              if (state is WeatherErrorstate &&
                  _lastWeatherSuccess != null) {
                return _buildWeatherUI(_lastWeatherSuccess!);
              }

              /// 🔁 ANY OTHER STATE → KEEP LAST UI
              if (_lastWeatherSuccess != null) {
                return _buildWeatherUI(_lastWeatherSuccess!);
              }

              /// 🔵 FIRST APP LOAD ONLY
              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }

  /// 🧱 EXTRACTED WEATHER UI (NO LOGIC INSIDE)
  Widget _buildWeatherUI(WeatherSuccessstate state) {
    return Container(
      decoration: BoxDecoration(
        gradient: state.ui.background,
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20.h),

            /// SEARCH BAR
            SearchBarWidget(
              controller: _searchController,
              onSearch: _onSearch,
            ),

            SizedBox(height: 25.h),

            /// WEATHER ICON
            Lottie_icon(lottiepath: state.ui.lottiAssest),

            /// CONDITION
            Text(
              state.ui.cond,
              style: AppTextstyle.condtionText,
            ),

            /// TEMPERATURE
            Text(
              "${state.temperature.toStringAsFixed(0)}°",
              style: AppTextstyle.tempratureText,
            ),

            SizedBox(height: 30.h),

            /// HOURLY FORECAST
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: BottomGlass(cityname: state.city),
            ),

            SizedBox(height: 20.h),

            /// DAY FORECAST
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: DayGlass(city: state.city),
            ),

            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
 