/// 통합 시 기존 프로젝트 모델과 필드를 대조할 기본 데이터 형식.
class StatusHistory {
  final String orderId, fromStatus, toStatus, actorRole;
  final DateTime createdAt;
  const StatusHistory({required this.orderId, required this.fromStatus, required this.toStatus, required this.actorRole, required this.createdAt});
}
