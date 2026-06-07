import '../../domain/entity/chat_message_entity.dart';

extension ChatiAiMapper on String {
  ChatMessageEntity toEntity() {
    return ChatMessageEntity(text: this, isUser: false);
  }
}
