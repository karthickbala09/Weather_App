// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:weather_app/core/constants/app_textstyle.dart';
// class GlassMorphism extends StatelessWidget {
//   final double height;
//   final String cityname;

//   const GlassMorphism({
//     super.key,
//     required this.height,
//     required this.cityname,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: height,
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.15),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         children: [
//           Icon(Icons.location_on, color: Colors.white),
//           SizedBox(width: 8),
//           Expanded(
//             child: Text(
//               cityname,
//               style: AppTextstyle.locationText,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
