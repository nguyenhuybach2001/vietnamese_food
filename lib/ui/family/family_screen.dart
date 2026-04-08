import 'package:flutter/material.dart';

class FamilyScreen extends StatelessWidget {
  const FamilyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gia Đình'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.add))
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Mẹ'),
            subtitle: Text('Sở thích: Ăn nhạt, không cay\nMón yêu thích: Canh cua'),
            isThreeLine: true,
          ),
          Divider(),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Bố'),
            subtitle: Text('Sở thích: Thích đồ xào, ăn mặn\nMón yêu thích: Thịt kho'),
            isThreeLine: true,
          )
        ],
      ),
    );
  }
}
