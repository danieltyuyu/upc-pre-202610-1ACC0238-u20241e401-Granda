import 'package:appgame/features/players/domain/player.dart';
abstract class PlayerRepository {
  Future<List<Player>> searchPlayers(String position);
  Future<List<Player>> getSelectedPlayers();
  Future<void> savePlayer(Player player);
  Future<void> deletePlayer(int id);
  Future<void> updatePlayerPosition(int id, String newPosition);
  Future<int> getSavedPlayersCount();
}