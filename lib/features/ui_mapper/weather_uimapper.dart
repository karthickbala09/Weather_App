// import 'package:flutter/material.dart';
// import 'package:weather_app/features/ui_mapper/ui_mapperconfig.dart';

// class WeatherUimapper {
//   static WeatherUIconfig map(String condition) {
//     final c = condition.toLowerCase().trim();

//     switch (c) {
//       /// ☀️ CLEAR
//       case "clear":
//         return WeatherUIconfig(
//           gradientColors: const [
//             Color(0xFF56CCF2),
//             Color(0xFF2F80ED),
//           ],
//           lottiePath: "assets/animation/clear.json",
//         );

//       /// ☁️ CLOUDS
//       case "clouds":
//         return WeatherUIconfig(
//           gradientColors: const [
//             Color(0xFF4B79A1),
//             Color(0xFF283E51),
//           ],
//           lottiePath: "assets/animation/cloudy.json",
//         );

//       /// 🌧️ RAIN
//       case "rain":
//       case "drizzle":
//         return WeatherUIconfig(
//           gradientColors: const [
//             Color(0xFF314755),
//             Color(0xFF26A0DA),
//           ],
//           lottiePath: "assets/animation/Rainy.json",
//         );

//       /// ⛈️ THUNDER
//       case "thunderstorm":
//         return WeatherUIconfig(
//           gradientColors: const [
//             Color(0xFF141E30),
//             Color(0xFF243B55),
//           ],
//           lottiePath: "assets/animation/thunder.json",
//         );

//       /// ❄️ SNOW
//       case "snow":
//         return WeatherUIconfig(
//           gradientColors: const [
//             Color(0xFFE6DADA),
//             Color(0xFF274046),
//           ],
//           lottiePath: "assets/animation/ssnow.json",
//         );

//       /// 🌫️ FOG / MIST / HAZE (Mumbai 🔥 fix)
//       case "mist":
//       case "fog":
//       case "haze":
//       case "smoke":
//       case "dust":
//         return WeatherUIconfig(
//           gradientColors: const [
//             Color(0xFF757F9A),
//             Color(0xFFD7DDE8),
//           ],
//           lottiePath: "assets/animation/fog.json",
//         );

//       /// 🌬️ WIND / SQUALL
//       case "wind":
//       case "squall":
//         return WeatherUIconfig(
//           gradientColors: const [
//             Color(0xFF83A4D4),
//             Color(0xFFB6FBFF),
//           ],
//           lottiePath: "assets/animation/Wind.json",
//         );

//       /// 🌪️ EXTREME
//       case "tornado":
//       case "ash":
//       case "sand":
//         return WeatherUIconfig(
//           gradientColors: const [
//             Color(0xFF232526),
//             Color(0xFF414345),
//           ],
//           lottiePath: "assets/animation/windyicon.json",
//         );

//       /// ❓ DEFAULT SAFE FALLBACK
//       default:
//         return WeatherUIconfig(
//           gradientColors: const [
//             Colors.blueGrey,
//             Colors.black54,
//           ],
//           lottiePath: "assets/animation/cloudy.json",
//         );
//     }
//   }
// }
