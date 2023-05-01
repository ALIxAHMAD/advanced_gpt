import 'package:advanced_gpt/features/promets/domain/entities/promet.dart';
import 'package:hive/hive.dart';
part 'promet.g.dart';

@HiveType(typeId: 2)
class PrometModel {
  @HiveField(0)
  final String system;
  @HiveField(1)
  final String user;
  @HiveField(2)
  final String assistant;
  @HiveField(3)
  final String id;

  PrometModel({
    required this.system,
    required this.user,
    required this.assistant,
    required this.id,
  });

  Promet toEntityPromet() {
    return Promet(
      system: system,
      user: user,
      assistant: assistant,
      id: id,
    );
  }
}

class PrometsModel {
  final List<PrometModel> promets;

  PrometsModel({
    required this.promets,
  });

  Promets toEntityPromets() {
    return Promets(
      promets: promets.map((e) => e.toEntityPromet()).toList(),
    );
  }
}
