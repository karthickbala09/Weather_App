import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class Lottie_icon extends StatefulWidget {
  final String lottiepath;
  const Lottie_icon({super.key, required this.lottiepath});

  @override
  State<Lottie_icon> createState() => _Lottie_iconState();
}

class _Lottie_iconState extends State<Lottie_icon> {
  @override
  Widget build(BuildContext context) {
    return Lottie.asset(widget.lottiepath,
      repeat: true,
      fit: BoxFit.contain,
      height: 200.h,
      width: 300.w,
    );
  }
}
