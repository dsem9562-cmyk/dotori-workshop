/// 통합 시 기존 프로젝트 모델과 필드를 대조할 기본 데이터 형식.
class Proposal {
  final String id, orderId;
  final int version;
  final List<String> attachmentIds;
  const Proposal({required this.id, required this.orderId, required this.version, required this.attachmentIds});
}
