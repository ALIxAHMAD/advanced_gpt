import 'package:hive/hive.dart';

import '../../../../../core/util/helper/id.dart';
import '../../../../../main.dart';
import '../../models/promet.dart';
import '../local_data_source.dart';

class HivePrometsDataSource implements PrometsLocalDataSource {
  final prometsBox = Hive.box<PrometModel>(prometsBoxName);
  @override
  Future<Id> createPromet(String system, String user, String assistant) async {
    final id = randomId();
    final promet = PrometModel(
      system: system,
      user: user,
      assistant: assistant,
      id: id.id,
    );
    await prometsBox.put(id.id, promet);
    return id;
  }

  @override
  Future<void> deletePromet(String id) async {
    await prometsBox.delete(id);
  }

  @override
  Future<PrometModel> getPromet(String id) async {
    final promet = prometsBox.get(id);
    if (promet == null) {
      throw Exception("Promet not found");
    }
    return promet;
  }

  @override
  Future<PrometsModel> listPromets() async {
    final promets = prometsBox.values.toList();
    return PrometsModel(promets: promets);
  }

  @override
  Future<void> updatePromet(
    String id,
    String system,
    String user,
    String assistant,
  ) async {
    final promet = prometsBox.get(id);
    if (promet == null) {
      throw Exception("Promet not found");
    }
    final updatedPromet = PrometModel(
      system: system,
      user: user,
      assistant: assistant,
      id: id,
    );
    await prometsBox.put(id, updatedPromet);
  }
}
