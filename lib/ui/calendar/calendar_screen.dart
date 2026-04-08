import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:lunar/lunar.dart';
import '../../models/traditional_holiday.dart';
import '../../data/traditional_holidays_data.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  String _selectedRegion = 'all'; // 'all', 'north', 'central', 'south'

  /// Tìm ngày lễ truyền thống dựa trên ngày âm lịch
  List<TraditionalHoliday> _getHolidaysForDay(DateTime day) {
    Lunar lunar = Lunar.fromDate(day);
    int lunarDay = lunar.getDay();
    int lunarMonth = lunar.getMonth();

    List<TraditionalHoliday> result = [];
    for (var holiday in vietnameseHolidays) {
      if (holiday.lunarDay == lunarDay) {
        if (holiday.lunarMonth == 0) {
          // lunarMonth == 0 => áp dụng cho tất cả các tháng (rằm, mùng 1)
          result.add(holiday);
        } else if (holiday.lunarMonth == lunarMonth) {
          result.add(holiday);
        }
      }
    }
    return result;
  }

  /// Kiểm tra ngày có phải ngày lễ không (để đánh dấu trên lịch)
  bool _isHoliday(DateTime day) {
    return _getHolidaysForDay(day).isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final holidays = _selectedDay != null
        ? _getHolidaysForDay(_selectedDay!)
        : [];
    final lunarInfo = _selectedDay != null
        ? Lunar.fromDate(_selectedDay!)
        : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lịch Thông Minh'),
        actions: [
          IconButton(
            icon: const Icon(Icons.today),
            tooltip: 'Hôm nay',
            onPressed: () {
              setState(() {
                _focusedDay = DateTime.now();
                _selectedDay = DateTime.now();
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // === LỊCH ===
          TableCalendar(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) {
              return isSameDay(_selectedDay, day);
            },
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            headerStyle: const HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
            ),
            rowHeight: 60,
            calendarBuilders: CalendarBuilders(
              defaultBuilder: (context, day, focusedDay) {
                return _buildCalendarCell(
                  day,
                  isToday: false,
                  isSelected: false,
                );
              },
              todayBuilder: (context, day, focusedDay) {
                return _buildCalendarCell(
                  day,
                  isToday: true,
                  isSelected: isSameDay(_selectedDay, day),
                );
              },
              selectedBuilder: (context, day, focusedDay) {
                return _buildCalendarCell(
                  day,
                  isToday: false,
                  isSelected: true,
                );
              },
              outsideBuilder: (context, day, focusedDay) {
                return _buildCalendarCell(
                  day,
                  isToday: false,
                  isSelected: false,
                  isOutside: true,
                );
              },
            ),
          ),

          // === THÔNG TIN NGÀY ĐÃ CHỌN ===
          if (_selectedDay != null && lunarInfo != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              color: Colors.deepOrange.withOpacity(0.1),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_month,
                    color: Colors.deepOrange,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${_selectedDay!.day}/${_selectedDay!.month}/${_selectedDay!.year}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.deepOrange,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'AL: ${lunarInfo.getDay()}/${lunarInfo.getMonth()}/${lunarInfo.getYear()}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // === BỘ LỌC VÙNG MIỀN ===
          if (holidays.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildRegionChip('all', 'Tất cả', Icons.flag),
                    const SizedBox(width: 6),
                    _buildRegionChip('north', 'Miền Bắc', Icons.landscape),
                    const SizedBox(width: 6),
                    _buildRegionChip('central', 'Miền Trung', Icons.temple_buddhist),
                    const SizedBox(width: 6),
                    _buildRegionChip('south', 'Miền Nam', Icons.park),
                  ],
                ),
              ),
            ),

          // === DANH SÁCH MÓN ĂN ===
          Expanded(
            child: holidays.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    itemCount: holidays.length,
                    itemBuilder: (context, index) {
                      return _buildHolidayCard(holidays[index]);
                    },
                  )
                : _selectedDay != null
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.restaurant_menu,
                          size: 48,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Không có ngày lễ truyền thống nào\ntrùng với ngày này.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 15, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.touch_app, size: 48, color: Colors.grey),
                        SizedBox(height: 12),
                        Text(
                          'Chọn một ngày trên lịch\nđể xem món ăn truyền thống',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 15, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  /// Chip chọn vùng miền
  Widget _buildRegionChip(String value, String label, IconData icon) {
    final isActive = _selectedRegion == value;
    return FilterChip(
      selected: isActive,
      avatar: Icon(
        icon,
        size: 18,
        color: isActive ? Colors.white : Colors.black54,
      ),
      label: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          color: isActive ? Colors.white : Colors.black87,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selectedColor: Colors.deepOrange,
      backgroundColor: Colors.grey[200],
      checkmarkColor: Colors.white,
      onSelected: (selected) {
        setState(() {
          _selectedRegion = value;
        });
      },
    );
  }

  /// Card hiển thị ngày lễ + danh sách món ăn
  Widget _buildHolidayCard(TraditionalHoliday holiday) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tiêu đề ngày lễ
            Row(
              children: [
                Icon(holiday.icon, size: 32, color: Colors.deepOrange),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        holiday.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        holiday.description,
                        style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 20),

            // === MIỀN BẮC ===
            if (_selectedRegion == 'all' || _selectedRegion == 'north')
              _buildRegionSection(
                'Miền Bắc',
                Icons.landscape,
                holiday.dishes.north,
                Colors.red[700]!,
              ),

            // === MIỀN TRUNG ===
            if (_selectedRegion == 'all' || _selectedRegion == 'central')
              _buildRegionSection(
                'Miền Trung',
                Icons.temple_buddhist,
                holiday.dishes.central,
                Colors.purple[700]!,
              ),

            // === MIỀN NAM ===
            if (_selectedRegion == 'all' || _selectedRegion == 'south')
              _buildRegionSection(
                'Miền Nam',
                Icons.park,
                holiday.dishes.south,
                Colors.green[700]!,
              ),
          ],
        ),
      ),
    );
  }

  /// Section cho mỗi vùng miền
  Widget _buildRegionSection(
    String title,
    IconData icon,
    List<RegionalDish> dishes,
    Color color,
  ) {
    if (dishes.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 18, color: color),
                const SizedBox(width: 6),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          ...dishes.map(
            (dish) => Padding(
              padding: const EdgeInsets.only(left: 8, bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dish.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          dish.description,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Ô ngày trên lịch - hiển thị cả ngày dương và âm lịch
  Widget _buildCalendarCell(
    DateTime day, {
    required bool isToday,
    required bool isSelected,
    bool isOutside = false,
  }) {
    Lunar lunar = Lunar.fromDate(day);
    String lunarText = lunar.getDay() == 1
        ? '${lunar.getDay()}/${lunar.getMonth()}'
        : '${lunar.getDay()}';
    bool isHoliday = !isOutside && _isHoliday(day);

    Color textColor = isOutside
        ? Colors.grey
        : Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    if (isToday || isSelected) {
      textColor = Colors.white;
    } else if (day.weekday == DateTime.sunday ||
        day.weekday == DateTime.saturday) {
      textColor = isOutside ? Colors.red.withOpacity(0.5) : Colors.red;
    }

    Color lunarColor = isOutside ? Colors.grey : Colors.grey[600]!;
    if (isToday || isSelected) {
      lunarColor = Colors.white70;
    }

    // Đánh dấu mùng 1 hoặc rằm (ngày 15 âm lịch)
    bool isSpecialLunar = lunar.getDay() == 1 || lunar.getDay() == 15;
    if (isSpecialLunar && !isToday && !isSelected && !isOutside) {
      lunarColor = Colors.deepOrange;
    }

    return Container(
      margin: const EdgeInsets.all(3.0),
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(8),
        color: isSelected
            ? Colors.orangeAccent
            : (isToday ? Colors.deepOrange : Colors.transparent),
        border: isHoliday && !isSelected && !isToday
            ? Border.all(color: Colors.deepOrange, width: 1.5)
            : null,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${day.day}',
              style: TextStyle(
                color: textColor,
                fontWeight: isToday || isSelected
                    ? FontWeight.bold
                    : FontWeight.normal,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 1),
            Text(
              lunarText,
              style: TextStyle(
                color: lunarColor,
                fontSize: 10,
                fontWeight: isSpecialLunar
                    ? FontWeight.w500
                    : FontWeight.normal,
              ),
            ),
            if (isHoliday && !isSelected && !isToday)
              Container(
                margin: const EdgeInsets.only(top: 1),
                width: 5,
                height: 5,
                decoration: const BoxDecoration(
                  color: Colors.deepOrange,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
