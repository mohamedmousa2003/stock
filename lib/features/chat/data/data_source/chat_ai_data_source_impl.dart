import 'package:injectable/injectable.dart';

import '../../../../config/app_services/gemini_ai_service.dart';
import '../../../../config/error_handling/execute_api.dart';
import '../../../../config/error_handling/result.dart';
import 'chat_ai_data_source.dart';

@LazySingleton(as: ChatAiDataSource)
class ChatAiDataSourceImpl implements ChatAiDataSource {
  final GeminiAiService _service;

  ChatAiDataSourceImpl(this._service);

  @override
  Future<Result<String>> sendMessage(String prompt) =>
      executeApi(() => _service.getResponse(prompt));
}
