// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  final String apiKey;
  Env({
    required this.apiKey,
  });

  factory Env.parseConfig() {
    return Env(
      apiKey: dotenv.env['OPEN_AI_API_KEY'] ?? "",
    );
  }
}
