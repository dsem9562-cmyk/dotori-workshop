import '../../models/message.dart';

abstract class ConversationRepository {
  List<Message> messagesFor(String orderId);
  void addMessage(Message message);
}
