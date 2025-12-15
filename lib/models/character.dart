class Character {
  final String id;
  final String name;
  final String house;

  Character({required this.id, required this.name, required this.house});

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] ?? '',
      name: json['name'] ?? 'Nome desconhecido',
      house: json['house'] ?? 'Sem casa',
    );
  }
}
