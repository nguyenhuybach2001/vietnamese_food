import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lunar/lunar.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/seasonal_dishes_data.dart';
import '../../data/recipes_data.dart';
import '../../data/traditional_holidays_data.dart';
import '../../models/traditional_holiday.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedRegion = 'north';
  String _selectedCategory = 'all';

  final Map<String, ({String label, IconData icon})> _regions = {
    'north': (label: 'Miền Bắc', icon: Icons.terrain),
    'central': (label: 'Miền Trung', icon: Icons.castle),
    'south': (label: 'Miền Nam', icon: Icons.tsunami),
  };

  final Map<String, ({String label, IconData icon})> _categories = {
    'all': (label: 'Tất cả', icon: Icons.restaurant),
    'main': (label: 'Món chính', icon: Icons.soup_kitchen),
    'soup': (label: 'Canh/Súp', icon: Icons.lunch_dining),
    'snack': (label: 'Ăn vặt', icon: Icons.tapas),
    'drink': (label: 'Đồ uống', icon: Icons.local_drink),
    'dessert': (label: 'Tráng miệng', icon: Icons.icecream),
  };

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final month = now.month;
    final lunar = Lunar.fromDate(now);
    final weather = estimateWeather(month, _selectedRegion);
    final temp = estimateTemperature(month, _selectedRegion);
    final season = getSeasonName(month, _selectedRegion);

    // Lấy danh sách món ăn theo vùng miền và tháng
    var dishes = getDishesByMonthAndRegion(month, _selectedRegion);
    if (_selectedCategory != 'all') {
      dishes = dishes.where((d) => d.category == _selectedCategory).toList();
    }

    // Kiểm tra hôm nay có ngày lễ nào không
    final holidays = _getTodayHolidays(now);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // === HEADER ===
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: Colors.deepOrange,
            title: const Text(
              'Hôm nay ăn gì?',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.white,
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFFF6B35), Color(0xFFD32F2F)],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 56, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Ngày tháng
                        Row(
                          children: [
                            Text(
                              '${now.day}/${now.month}/${now.year}',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white24,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'ÂL: ${lunar.getDay()}/${lunar.getMonth()}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        // Thông tin mùa & thời tiết
                        Row(
                          children: [
                            Icon(
                              _getSeasonIcon(season),
                              color: Colors.white,
                              size: 32,
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  season,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  weatherDescription(weather, temp),
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // === NGÀY LỄ HÔM NAY ===
          if (holidays.isNotEmpty)
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.orange[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.celebration,
                          color: Colors.deepOrange,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Ngày lễ hôm nay',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ...holidays.map(
                      (h) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.auto_awesome,
                              color: Colors.red,
                              size: 16,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              h.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // === BỘ LỌC VÙNG MIỀN ===
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Chọn vùng miền',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: _regions.entries.map((entry) {
                      final isActive = _selectedRegion == entry.key;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: InkWell(
                            onTap: () =>
                                setState(() => _selectedRegion = entry.key),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: isActive
                                    ? Colors.deepOrange
                                    : Colors.grey[100],
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isActive
                                      ? Colors.deepOrange
                                      : Colors.grey[300]!,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Icon(
                                    entry.value.icon,
                                    size: 20,
                                    color: isActive
                                        ? Colors.white
                                        : Colors.grey[600],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    entry.value.label,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: isActive
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                      color: isActive
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),

          // === THÔNG TIN TỔNG QUAN ===
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: Colors.deepOrange,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _regions[_selectedRegion]!.label,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                '$season • $temp°C',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => _showRandomDish(dishes),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.casino, size: 24),
                        Text('Ngẫu nhiên', style: TextStyle(fontSize: 10)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // === BỘ LỌC LOẠI MÓN ===
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: _categories.entries.map((entry) {
                    final isActive = _selectedCategory == entry.key;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: FilterChip(
                        avatar: Icon(
                          entry.value.icon,
                          size: 16,
                          color: isActive ? Colors.white : Colors.deepOrange,
                        ),
                        label: Text(entry.value.label),
                        selected: isActive,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = entry.key),
                        selectedColor: Colors.deepOrange,
                        checkmarkColor: Colors.white,
                        labelStyle: TextStyle(
                          color: isActive ? Colors.white : Colors.black87,
                          fontSize: 12,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),

          // === DANH SÁCH MÓN ĂN ===
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(
                'Gợi ý cho bạn (Tháng $month)',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final dish = dishes[index];
              return _buildDishCard(dish);
            }, childCount: dishes.length),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 30)),
        ],
      ),
    );
  }

  Widget _buildDishCard(SeasonalDish dish) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        onTap: () => _showDishDetail(dish),
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.deepOrange.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  _getCategoryIconData(dish.category),
                  color: Colors.deepOrange,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dish.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dish.description,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _showDishDetail(SeasonalDish dish) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final recipe = getRecipe(dish.name);
        return DraggableScrollableSheet(
          initialChildSize: 0.8,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          expand: false,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.deepOrange.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          _getCategoryIconData(dish.category),
                          size: 36,
                          color: Colors.deepOrange,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dish.name,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              _regions[dish.region]!.label,
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    dish.description,
                    style: const TextStyle(fontSize: 15, height: 1.5),
                  ),
                  const SizedBox(height: 20),
                  if (recipe != null) ...[
                    _buildSectionTitle('Nguyên liệu', Icons.shopping_basket),
                    ...recipe.ingredients.map(
                      (ing) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          '• $ing',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildSectionTitle('Cách nấu', Icons.restaurant),
                    ...recipe.steps.asMap().entries.map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 10,
                              backgroundColor: Colors.deepOrange,
                              child: Text(
                                '${e.key + 1}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                e.value,
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _openRecipeWeb(dish.name),
                          icon: const Icon(Icons.language),
                          label: const Text('Xem trên Web'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _openYoutubeSearch(dish.name),
                          icon: const Icon(Icons.play_circle),
                          label: const Text('Xem YouTube'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepOrange, size: 20),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.deepOrange,
            ),
          ),
        ],
      ),
    );
  }

  void _showRandomDish(List<SeasonalDish> dishes) {
    if (dishes.isEmpty) return;
    final dish = dishes[Random().nextInt(dishes.length)];
    _showDishDetail(dish);
  }

  IconData _getSeasonIcon(String season) {
    if (season.contains('Xuân')) return Icons.local_florist;
    if (season.contains('Hè') || season.contains('Hạ')) return Icons.wb_sunny;
    if (season.contains('Thu')) return Icons.eco;
    if (season.contains('Khô')) return Icons.wb_sunny;
    if (season.contains('Mưa')) return Icons.water_drop;
    return Icons.ac_unit;
  }

  IconData _getCategoryIconData(String category) {
    return _categories[category]?.icon ?? Icons.restaurant;
  }

  Future<void> _openRecipeWeb(String dishName) async {
    final url = Uri.parse(
      'https://www.google.com/search?q=cách+nấu+${Uri.encodeComponent(dishName)}',
    );
    if (!await launchUrl(url)) throw Exception('Could not launch $url');
  }

  Future<void> _openYoutubeSearch(String dishName) async {
    final url = Uri.parse(
      'https://www.youtube.com/results?search_query=cách+nấu+${Uri.encodeComponent(dishName)}',
    );
    if (!await launchUrl(url)) throw Exception('Could not launch $url');
  }

  List<TraditionalHoliday> _getTodayHolidays(DateTime now) {
    final lunar = Lunar.fromDate(now);
    return vietnameseHolidays
        .where(
          (h) =>
              (h.lunarMonth == lunar.getMonth() || h.lunarMonth == 0) &&
              h.lunarDay == lunar.getDay(),
        )
        .toList();
  }
}
