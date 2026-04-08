import 'member.dart';

class Family {
  final String id;
  final String name;
  final List<Member> members;

  Family({
    required this.id,
    required this.name,
    this.members = const [],
  });

  factory Family.fromMap(Map<String, dynamic> map, String id) {
    return Family(
      id: id,
      name: map['name'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
    };
  }
}
