import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:home_widget/home_widget.dart';
import 'package:http/http.dart' as http;
import 'package:lunar/lunar.dart';

/// Service quản lý dữ liệu cho Home Screen Widget.
/// Lấy vị trí GPS, gọi API thời tiết, tính ngày âm lịch,
/// rồi truyền data sang native widget qua home_widget.
class WidgetService {
  static const String appGroupId = 'group.com.bach.vietnamesefood';
  static const String iOSWidgetName = 'VietnameseFoodWidget';
  static const String androidWidgetName = 'VietnameseFoodWidgetProvider';

  /// Khởi tạo home_widget
  static Future<void> initialize() async {
    HomeWidget.setAppGroupId(appGroupId);
  }

  /// Cập nhật toàn bộ dữ liệu cho widget
  static Future<void> updateWidgetData() async {
    try {
      final now = DateTime.now();

      // 1. Tính ngày âm lịch
      final lunar = Lunar.fromDate(now);
      final solarDate = '${now.day}/${now.month}/${now.year}';
      final lunarDate = '${lunar.getDay()}/${lunar.getMonth()}';
      final lunarYear = '${lunar.getYear()}';

      // 2. Lấy vị trí GPS & nhiệt độ
      String temperature = '--°C';
      String locationName = 'Việt Nam';

      try {
        final position = await _getCurrentPosition();
        if (position != null) {
          // Lấy tên thành phố
          locationName = await _getLocationName(
            position.latitude,
            position.longitude,
          );

          // Lấy nhiệt độ từ Open-Meteo API
          temperature = await _getTemperature(
            position.latitude,
            position.longitude,
          );
        }
      } catch (e) {
        // Nếu không lấy được vị trí, dùng giá trị mặc định
        print('Widget: Không lấy được vị trí - $e');
      }

      // 3. Lưu data cho widget
      await HomeWidget.saveWidgetData<String>('solar_date', solarDate);
      await HomeWidget.saveWidgetData<String>('lunar_date', lunarDate);
      await HomeWidget.saveWidgetData<String>('lunar_year', lunarYear);
      await HomeWidget.saveWidgetData<String>('temperature', temperature);
      await HomeWidget.saveWidgetData<String>('location_name', locationName);

      // 4. Trigger widget refresh
      await HomeWidget.updateWidget(
        iOSName: iOSWidgetName,
        androidName: androidWidgetName,
      );

      print('Widget: Đã cập nhật data - $solarDate | ÂL: $lunarDate | $temperature | $locationName');
    } catch (e) {
      print('Widget: Lỗi cập nhật - $e');
    }
  }

  /// Lấy vị trí hiện tại
  static Future<Position?> _getCurrentPosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return null;
    }

    if (permission == LocationPermission.deniedForever) return null;

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.low,
        timeLimit: Duration(seconds: 10),
      ),
    );
  }

  /// Reverse geocoding: tọa độ → tên thành phố
  static Future<String> _getLocationName(double lat, double lng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return place.locality ??
            place.subAdministrativeArea ??
            place.administrativeArea ??
            'Việt Nam';
      }
    } catch (e) {
      print('Widget: Lỗi geocoding - $e');
    }
    return 'Việt Nam';
  }

  /// Gọi Open-Meteo API lấy nhiệt độ hiện tại (free, không cần API key)
  static Future<String> _getTemperature(double lat, double lng) async {
    try {
      final url = Uri.parse(
        'https://api.open-meteo.com/v1/forecast'
        '?latitude=$lat'
        '&longitude=$lng'
        '&current=temperature_2m',
      );

      final response = await http.get(url).timeout(
        const Duration(seconds: 10),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final temp = data['current']['temperature_2m'];
        return '${temp.round()}°C';
      }
    } catch (e) {
      print('Widget: Lỗi API thời tiết - $e');
    }
    return '--°C';
  }
}
