import 'package:flutter/material.dart';

class AppColors {
  // -------- EXISTING (DO NOT TOUCH) --------
  static final glasscolor = Colors.white.withValues(alpha: 0.2);
  static final glassbordercolor = Colors.white.withValues(alpha: 0.3);
  static final climatecolor = const Color.fromARGB(255, 113, 186, 246);

  static final gradientcolor = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFB3E5FC), // light sky blue (top)
      Color(0xFF4FC3F7), // medium blue (middle)
      Color(0xFF0288D1), // bright deep blue (bottom)
    ],
  );

  // -------- ADDED (FOR DIFFERENT WEATHER) --------
  static final sunnyGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFF9C4), Color(0xFFFFEB3B), Color(0xFFFFA000)],
  );

  static final cloudyGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFE0E0E0), Color(0xFF90A4AE), Color(0xFF546E7A)],
  );

  static final rainyGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFB3E5FC), Color(0xFF4FC3F7), Color(0xFF0288D1)],
  );

  static final thunderGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF616161), Color(0xFF212121), Color(0xFF000000)],
  );

  static final snowGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFDFEFE), // pure snow white
      Color(0xFFECEFF1), // light cold grey
      Color(0xFFCFD8DC), // soft icy grey (bottom)
    ],
  );
  static final windGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFE0F7FA), // light sky / air
      Color(0xFF80DEEA), // cool breeze blue
      Color(0xFF26C6DA), // windy cyan
    ],
  );

  static final fogGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFECEFF1), Color(0xFFB0BEC5), Color(0xFF78909C)],
  );
}
