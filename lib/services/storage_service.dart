/// 실제 업로드 구현이 아닌 기존 프로젝트 파일 서비스의 연결 계약.
abstract class StorageService {
  Future<String> upload(String orderId, String localPath);
}
