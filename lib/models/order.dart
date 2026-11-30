/// 통합 시 기존 프로젝트 모델과 필드를 대조할 기본 데이터 형식.
class Order {
  final String id, productId;
  final int total;
  final String status;
  const Order({required this.id, required this.productId, required this.total, required this.status});
}
