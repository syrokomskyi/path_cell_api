import 'package:test/test.dart';
import 'package:path_cell_api/path_cell_api.dart';

/// tests for PlayerApi
void main() {
  final instance = PathCellApi().getPlayerApi();

  group(PlayerApi, () {
    // Get Player info by nick.
    //
    //Future<Player> about(String playerNick) async
    test('test about', () async {
      // TODO
    });
  });
}
