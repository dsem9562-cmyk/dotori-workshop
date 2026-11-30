/// 통합 시 기존 프로젝트 모델과 필드를 대조할 기본 데이터 형식.
class Message {
  final String id, orderId, senderRole, text;
  final DateTime createdAt;
  const Message({required this.id, required this.orderId, required this.senderRole, required this.text, required this.createdAt});
}
