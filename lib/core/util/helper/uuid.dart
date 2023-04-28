import 'package:xid/xid.dart';

// Generates a unique identifier
String randomId() {
  final id = Xid();
  return id.toString();
}
