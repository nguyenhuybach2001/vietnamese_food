import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Món Yêu Thích'),
      ),
      body: const Center(
        child: Text('Danh sách món ăn được lưu sẽ hiển thị ở đây.'),
      ),
    );
  }
}
