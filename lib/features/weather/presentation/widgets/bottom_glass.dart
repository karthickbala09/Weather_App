import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import 'package:weather_app/core/constants/app_colors.dart';
import 'package:weather_app/core/constants/app_textstyle.dart';
import 'package:weather_app/features/weather/domain/entities/forecast_entity.dart';
import 'package:weather_app/features/weather/presentation/forecast_bloc/forecast_bloc_bloc.dart';
class BottomGlass extends StatelessWidget {
  final String cityname;
  const BottomGlass({super.key, required this.cityname});

  /// ✅ cache last success forecast
  static List<ForecastEntity>? _lastForecast;

  List<ForecastEntity> getTodayHours(List<ForecastEntity> list) {
    final now = DateTime.now();

    return list.where((item) {
      return item.dateTime.year == now.year &&
          item.dateTime.month == now.month &&
          item.dateTime.day == now.day;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForecastBlocBloc, ForecastBlocState>(
      builder: (context, state) {
        /// 🔵 LOADING (keep height)
        if (state is Forecastloadingstate && _lastForecast == null) {
          return SizedBox(
            height: 180.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        /// 🟢 SUCCESS → save data
        if (state is ForecastSuccessState) {
          _lastForecast = state.forecast;
        }

        /// ❗ ERROR → DO NOT REMOVE UI
        if (_lastForecast == null) {
          return SizedBox(height: 180.h); // safe fallback
        }

        final hourly = getTodayHours(_lastForecast!);

        return SizedBox(
          height: 180.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: hourly.length,
            itemBuilder: (context, index) {
              final item = hourly[index];
              final time = DateFormat('h a').format(item.dateTime);

              return Padding(
                padding: EdgeInsets.all(4.w),
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.r),
                    topRight: Radius.circular(20.r),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      width: 150.w,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      decoration: BoxDecoration(
                        color: AppColors.glasscolor,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20.r),
                          topRight: Radius.circular(20.r),
                        ),
                        border: Border.all(
                          width: 1.5.w,
                          color: AppColors.glassbordercolor,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(time, style: AppTextstyle.bottomTime),
                          Image.network(
                            item.icon,
                            height: 50.h,
                            width: 50.w,
                          ),
                          Text(
                            "${item.temperature.toStringAsFixed(0)}°",
                            style: AppTextstyle.bottomcontainerTemp,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
