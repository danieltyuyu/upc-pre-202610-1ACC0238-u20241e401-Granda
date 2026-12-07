import 'package:superhero/features/home/infrastructure/remote/image_dto.dart';
import 'package:superhero/features/home/infrastructure/remote/power_stats_dto.dart';

class HeroDto {
  final int id;
  final String name;
  final PowerStatsDto powerStats;
  final ImageDto image;

  const new ({
    required this.id,
    required this.name,
    required this.powerStats,
    required this.image,
  });

  factory HeroDto.fromJson(Map<String, dynamic> json) {

    return HeroDto(
      id: int.tryParse(json['id']) ?? 0,
      name: json['name'] as String,
      powerStats: PowerStatsDto.fromJson(json['powerstats']),
      image: ImageDto.fromJson(json['image']),
    );
  }

}

