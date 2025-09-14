// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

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

  @override
  Future<Stream<ItemBodyCompletion>> itemBodyCompletionStream(
    String system,
    String user,
    String assistant,
  ) async {
    final bodyCompletion = openAI.chat.createStream(
      model: "gpt-3.5-turbo-0613",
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
    final stream = StreamController<ItemBodyCompletion>();
    bodyCompletion.listen((event) {
      return stream
          .add(ItemBodyCompletion(body: event.choices[0].delta.content ?? ""));
    }, onDone: () {
      stream.close();
    }, onError: (e) {
      stream.addError(e);
    });
    return stream.stream;
  }
}
