// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dart_openai/openai.dart';

import 'package:advanced_gpt/features/items/data/datasources/remote_datasource/data_source.dart';
import 'package:advanced_gpt/features/items/domain/entities/item.dart';

class OpenAIItemsDataSource implements ItemsRemoteDataSource {
  final OpenAI openAI;
  OpenAIItemsDataSource({
    required this.openAI,
  });
  @override
  Future<ItemBodyCompletion> itemBodyCompletion(
    String system,
    String user,
    String assistant,
  ) async {
    final bodyCompletion = await openAI.chat.create(
      model: "gpt-3.5-turbo",
      messages: [
        OpenAIChatCompletionChoiceMessageModel(
          role: OpenAIChatMessageRole.system,
          content: system,
        ),
        OpenAIChatCompletionChoiceMessageModel(
          role: OpenAIChatMessageRole.user,
          content: user,
        ),
        OpenAIChatCompletionChoiceMessageModel(
          role: OpenAIChatMessageRole.assistant,
          content: assistant,
        ),
      ],
    );
    return ItemBodyCompletion(
      body: bodyCompletion.choices[0].message.content,
    );
  }
}
