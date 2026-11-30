# 규민님 실행·통합 안내

## 먼저 확인할 것

1. README와 VALIDATION.md를 읽습니다.
2. Flutter SDK 3.22 이상 / Dart 3.4 이상 환경에서 아래 순서로 실행합니다.
3. 앱 상단 격자 아이콘의 전체 UI 목록에서 화면 번호·제목을 검색합니다.

```sh
git clone https://github.com/dsem9562-cmyk/dotori-workshop.git
cd dotori-workshop
flutter create --platforms=android,web --project-name dotori_flutter_ui .
flutter pub get
flutter analyze
flutter run -d chrome
```

Flutter가 만든 기본 카운터용 test/widget_test.dart는 현재 UI와 맞지 않으므로 교체하거나 제거합니다. 플랫폼 생성 전 커밋 상태를 확인하고 기존 lib·assets·pubspec.yaml을 유지합니다. Windows 데스크톱이 필요하면 Windows 개발 환경에서 플랫폼을 추가합니다.

## 역할

| 담당 | 범위 |
| --- | --- |
| 정예은 | 서비스 기획·전체 디자인·상품/옵션/구매/내 주문·실물 제작 |
| 박규민 | 모의 역할 전환·소통방·샘플 자료·시안/완성품 승인·판매자 관리·공통 메모리 데이터 |
| 공동 | 모델·상태명 합의, 주문 ID 연결, 통합 테스트 |

현재 PreviewState와 예시 데이터는 UI 시연용입니다. Product/Order/Message/Attachment/Proposal/Approval/StatusHistory와 공통 메모리 저장소를 연결해야 합니다. 화면 이동·역할 전환 중에는 유지하고 종료·새로고침 시 초기화합니다. 외부 API·추가 패키지·실결제를 도입하지 않습니다.

## 통합 순서

1. 공통 모델·상태명·가격 계산을 합의합니다.
2. 구매 성공 시 주문을 한 번 생성하고 소통방에 주문 ID를 전달합니다.
3. 동일 주문 ID로 소통방·내 주문 상태를 연결합니다.
4. 최신 시안만 승인하고 일반 도장의 파일·시안 단계는 생략합니다.
5. 시안 확정 → 제작 중 → 완성품 확정 → 발송 대기 → 판매자 발송 → 배송 중 → 구매자 도착 확인 순서를 검증합니다.

기존 프로젝트에 통합할 때 main.dart나 라우팅을 통째로 덮어쓰지 말고 별도 작업 브랜치에서 화면과 공통 위젯을 옮깁니다. 이 저장소를 보는 링크만으로 쓰기 권한이 생기지는 않습니다. 협업 초대 전에도 복제·검토 가능한 공개 저장소라면 자료를 확인할 수 있습니다.
