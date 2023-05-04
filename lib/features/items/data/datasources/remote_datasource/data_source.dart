import 'package:advanced_gpt/features/items/domain/entities/item.dart';

abstract class ItemsRemoteDataSource {
  // Item's body completion from chat gpt by roles messages
  Future<ItemBodyCompletion> itemBodyCompletion(
    String system,
    String user,
    String assistant,
  );
  Future<Stream<ItemBodyCompletion>> itemBodyCompletionStream(
    String system,
    String user,
    String assistant,
  );
}
