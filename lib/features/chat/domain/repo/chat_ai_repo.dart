import '../../../../config/error_handling/result.dart';
import '../entity/chat_conversation_entity.dart';
import '../entity/chat_message_entity.dart';

abstract interface class ChatAiRepo {
  Future<Result<ChatMessageEntity>> sendMessage({required String prompt});

  Future<List<ChatConversationEntity>> getAllConversations();

  Future<void> saveConversation(ChatConversationEntity conversation);

  Future<void> deleteConversation(String conversationId);

  Future<ChatConversationEntity?> getConversation(String conversationId);
}
