/// 통합 시 기존 프로젝트 모델과 필드를 대조할 기본 데이터 형식.
class Attachment {
  final String id, orderId, assetPath;
  const Attachment({required this.id, required this.orderId, required this.assetPath});
}
