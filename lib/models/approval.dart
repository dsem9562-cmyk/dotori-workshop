/// 통합 시 기존 프로젝트 모델과 필드를 대조할 기본 데이터 형식.
class Approval {
  final String orderId, proposalId, actorRole;
  final int version;
  final DateTime approvedAt;
  const Approval({required this.orderId, required this.proposalId, required this.actorRole, required this.version, required this.approvedAt});
}
