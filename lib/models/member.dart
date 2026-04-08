class Member {
  final String id;
  final String name;
  final String birthday;
  final List<String> preferences;
  final List<String> favoriteFoods;

  Member({
    required this.id,
    required this.name,
    required this.birthday,
    required this.preferences,
    required this.favoriteFoods,
  });

  factory Member.fromMap(Map<String, dynamic> map, String id) {
    return Member(
      id: id,
      name: map['name'] ?? '',
      birthday: map['birthday'] ?? '',
      preferences: List<String>.from(map['preferences'] ?? []),
      favoriteFoods: List<String>.from(map['favoriteFoods'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'birthday': birthday,
      'preferences': preferences,
      'favoriteFoods': favoriteFoods,
    };
  }
}
