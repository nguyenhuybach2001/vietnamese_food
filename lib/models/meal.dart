class Meal {
  final String id;
  final String name;
  final String type;
  final List<String> season;
  final List<String> tags;

  Meal({
    required this.id,
    required this.name,
    required this.type,
    required this.season,
    required this.tags,
  });

  factory Meal.fromMap(Map<String, dynamic> map, String id) {
    return Meal(
      id: id,
      name: map['name'] ?? '',
      type: map['type'] ?? '',
      season: List<String>.from(map['season'] ?? []),
      tags: List<String>.from(map['tags'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'type': type,
      'season': season,
      'tags': tags,
    };
  }
}
