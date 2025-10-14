import 'package:hive/hive.dart';

part 'character.g.dart';

@HiveType(typeId: 0)
class Character extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String image;

  @HiveField(3)
  final String status;

  Character({
    required this.id,
    required this.name,
    required this.image,
    required this.status,
  });
  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: int.parse(json['id']),
      name: json['name'],
      image: json['image'],
      status: json['status'],
    );
  }
}
