import 'package:superhero/features/home/domain/power_stats.dart';

class Hero {
  final int id;
  final String name;
  final PowerStats powerStats;
  final String image;

  const new ({
    required this.id,
    required this.name,
    required this.powerStats,
    required this.image,
  });

}


