import 'package:geolocator/geolocator.dart';

class Locationservice {
  static Future<bool> requestpermission() async {
    // 1️⃣ Check if GPS is ON
    bool enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) {
      print("❌ GPS is OFF");
      await Geolocator.openLocationSettings();
      return false;
    }

    // 2️⃣ Check app permission
    LocationPermission permission = await Geolocator.checkPermission();
    print("🔍 Current permission: $permission");

    // 3️⃣ Request permission if denied
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      print("📢 Permission after request: $permission");
    }

    // 4️⃣ Handle denied forever
    if (permission == LocationPermission.deniedForever) {
      print("⛔ Permission denied forever");
      await Geolocator.openAppSettings();
      return false;
    }

    // 5️⃣ Allow only valid permissions
    return permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always;
  }

  static Future<Position> getCurrentLocation() async {
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
