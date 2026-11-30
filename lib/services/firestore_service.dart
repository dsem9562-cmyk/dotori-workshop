/// Firebase 연동 경계. 기존 프로젝트 구현을 이 위치에 연결하세요.
/// 현재는 Firebase 패키지·네트워크·DB 동작을 포함하지 않습니다.
abstract class FirestoreService {
  Future<Map<String, Object?>?> readOrder(String orderId);
  Future<void> writeOrder(String orderId, Map<String, Object?> data);
}
