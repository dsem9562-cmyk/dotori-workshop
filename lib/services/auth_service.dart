/// 실제 회원 인증 아님. 과제용 역할 전환. UI 연결은 후속 작업.
enum AppRole { buyer, seller }
class AuthService {
  AppRole role = AppRole.buyer;
  void selectRole(AppRole value) { role = value; }
}
