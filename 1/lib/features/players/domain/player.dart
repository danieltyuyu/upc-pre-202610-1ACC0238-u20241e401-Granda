class Player {
  final int id;
  final String name;
  final String country;
  final int age;
  final String position;
  final double weight;
  final double height;
  final int nationalTeamMatches;
  final int nationalTeamGoals;
  final int worldCupsPlayed;
  final int jerseyNumber;
  final String photoUrl;

  const Player({
    required this.id,
    required this.name,
    required this.country,
    required this.age,
    required this.position,
    required this.weight,
    required this.height,
    required this.nationalTeamMatches,
    required this.nationalTeamGoals,
    required this.worldCupsPlayed,
    required this.jerseyNumber,
    required this.photoUrl,
  });
}