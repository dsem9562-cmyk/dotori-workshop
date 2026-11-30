import '../../models/order.dart';
import '../../models/message.dart';
import 'order_repository.dart';
import 'conversation_repository.dart';

/// 연결 준비용 저장소. 기존 preview UI는 아직 이 저장소를 사용하지 않음.
class InMemoryRepository implements OrderRepository, ConversationRepository {
  final Map<String, Order> _orders = {};
  final List<Message> _messages = [];
  @override
  Order? findOrder(String id) => _orders[id];
  @override
  List<Order> get orders => List.unmodifiable(_orders.values);
  @override
  void saveOrder(Order order) { _orders[order.id] = order; }
  @override
  List<Message> messagesFor(String orderId) => List.unmodifiable(_messages.where((m) => m.orderId == orderId));
  @override
  void addMessage(Message message) {
    if (!_orders.containsKey(message.orderId)) { throw StateError('주문을 먼저 저장하세요.'); }
    if (_messages.any((m) => m.id == message.id)) { throw StateError('중복 메시지 ID'); }
    _messages.add(message);
  }
  void clear() { _orders.clear(); _messages.clear(); }
}
