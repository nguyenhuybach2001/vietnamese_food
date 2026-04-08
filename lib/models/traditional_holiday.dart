import 'package:flutter/material.dart';

/// Món ăn truyền thống theo vùng miền
class RegionalDish {
  final String name;
  final String description;
  final String? imageUrl;

  const RegionalDish({
    required this.name,
    required this.description,
    this.imageUrl,
  });
}

/// Món ăn chia theo 3 miền: Bắc, Trung, Nam
class RegionalDishes {
  final List<RegionalDish> north; // Miền Bắc
  final List<RegionalDish> central; // Miền Trung
  final List<RegionalDish> south; // Miền Nam

  const RegionalDishes({
    required this.north,
    required this.central,
    required this.south,
  });
}

/// Ngày lễ truyền thống Việt Nam
class TraditionalHoliday {
  final String name;
  final String description;
  final int lunarMonth;
  final int lunarDay;
  final bool isLunar; // true = âm lịch, false = dương lịch
  final int? solarMonth; // dùng khi isLunar = false
  final int? solarDay;
  final RegionalDishes dishes;
  final IconData icon;

  const TraditionalHoliday({
    required this.name,
    required this.description,
    required this.lunarMonth,
    required this.lunarDay,
    this.isLunar = true,
    this.solarMonth,
    this.solarDay,
    required this.dishes,
    required this.icon,
  });
}
