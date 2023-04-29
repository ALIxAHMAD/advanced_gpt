// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:xid/xid.dart';

// Generates a unique identifier
Id randomId() {
  final id = Xid();
  return Id(id: id.toString());
}

class Id {
  final String id;
  Id({
    required this.id,
  });
}
