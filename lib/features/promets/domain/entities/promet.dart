// ignore_for_file: public_member_api_docs, sort_constructors_first

// Our promet core entity
class Promet {
  final String system;
  final String user;
  final String assistant;
  final String id;
  Promet({
    required this.system,
    required this.user,
    required this.assistant,
    required this.id,
  });
  factory Promet.empty() {
    return Promet(
      system: "",
      user: "",
      assistant: "",
      id: "",
    );
  }
}

class Promets {
  final List<Promet> promets;
  Promets({
    required this.promets,
  });
}
