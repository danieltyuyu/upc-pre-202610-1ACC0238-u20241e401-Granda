class HeroEntity {
  final int id;
  final String name;
  final String image;
  final int intelligence;
  final int strength;
  final int speed;
  final int durability;
  final int power;
  final int combat;

  const new({
    required this.id,
    required this.name,
    required this.image,
    required this.intelligence,
    required this.strength,
    required this.speed,
    required this.durability,
    required this.power,
    required this.combat,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'intelligence': intelligence,
      'strength': strength,
      'speed': speed,
      'durability': durability,
      'power': power,
      'combat': combat,
    };
  }

  factory HeroEntity.fromMap(Map<String, dynamic> map) {
    return HeroEntity(
      id: map['id'] as int,
      name: map['name'] as String,
      image: map['image'] as String,
      intelligence: map['intelligence'] as int,
      strength: map['strength'] as int,
      speed: map['speed'] as int,
      durability: map['durability'] as int,
      power: map['power'] as int,
      combat: map['combat'] as int,
    );
  }
}
