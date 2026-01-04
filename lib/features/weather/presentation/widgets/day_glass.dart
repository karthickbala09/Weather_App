import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import 'package:weather_app/core/constants/app_colors.dart';
import 'package:weather_app/core/constants/app_textstyle.dart';
import 'package:weather_app/features/weather/domain/entities/forecast_entity.dart';
import 'package:weather_app/features/weather/presentation/forecast_bloc/forecast_bloc_bloc.dart';
class DayGlass extends StatelessWidget {
  final String city;
  const DayGlass({super.key, required this.city});

  /// ✅ cache last success forecast
  static List<ForecastEntity>? _lastForecast;

  /// 🔹 Extract next 5 days (skip today)
  List<ForecastEntity> extractFiveDays(List<ForecastEntity> list) {
    final today = DateTime.now();
    final todayOnly = DateTime(today.year, today.month, today.day);

    final Map<String, ForecastEntity> dailyMap = {};

    for (final item in list) {
      final d = item.dateTime;
      final key = "${d.year}-${d.month}-${d.day}";

      // ❌ Skip today
      if (d.year == todayOnly.year &&
          d.month == todayOnly.month &&
          d.day == todayOnly.day) continue;

      // ✅ One item per day
      dailyMap.putIfAbsent(key, () => item);
    }

    return dailyMap.values.take(5).toList();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForecastBlocBloc, ForecastBlocState>(
      builder: (context, state) {
        /// 🔵 FIRST LOAD ONLY
        if (state is Forecastloadingstate && _lastForecast == null) {
          return const Center(child: CircularProgressIndicator());
        }

        /// 🟢 SUCCESS → SAVE DATA
        if (state is ForecastSuccessState) {
          _lastForecast = state.forecast;
        }

        /// ❗ ERROR BUT NO DATA YET
        if (_lastForecast == null) {
          return const SizedBox(); // safe fallback
        }

        /// ✅ ALWAYS RENDER USING LAST DATA
        final days = extractFiveDays(_lastForecast!);

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28.r),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                padding: EdgeInsets.all(18.w),
                decoration: BoxDecoration(
                  color: AppColors.glasscolor,
                  borderRadius: BorderRadius.circular(28.r),
                  border: Border.all(
                    width: 1.2,
                    color: AppColors.glassbordercolor,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Days", style: AppTextstyle.nextweek),
                    SizedBox(height: 20.h),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: days.length,
                      itemBuilder: (context, index) {
                        final item = days[index];
                        final dayName =
                            DateFormat('EEE').format(item.dateTime);

                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: Row(
                            children: [
                              /// DAY
                              SizedBox(
                                width: 80.w,
                                child: Text(
                                  dayName,
                                  style: AppTextstyle.daycard,
                                ),
                              ),

                              /// ICON
                              Expanded(
                                child: Center(
                                  child: Image.network(
                                    item.icon,
                                    width: 40.w,
                                  ),
                                ),
                              ),

                              /// TEMP
                              SizedBox(
                                width: 50.w,
                                child: Text(
                                  "${item.temperature.toStringAsFixed(0)}°",
                                  textAlign: TextAlign.end,
                                  style: AppTextstyle.daycard,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
