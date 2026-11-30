/// 통합 시 기존 프로젝트 모델과 필드를 대조할 기본 데이터 형식.
class Product {
  final String id, name;
  final int basePrice;
  const Product({required this.id, required this.name, required this.basePrice});
}
