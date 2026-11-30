# 요청 구조에 맞춘 별도 버전

사용자가 제공한 파일명을 그대로 사용한다. 기존 main 브랜치 UI 원본은 변경하지 않는다.

| 요청 파일 | 연결한 기존 UI | 클래스 |
| --- | --- | --- |
| lib/screens/01_role_select_screen.dart | A02 | RoleSelectScreen |
| lib/screens/02_home_screen.dart | B01 | HomeScreen |
| lib/screens/03_product_screen.dart | B02 | ProductScreen |
| lib/screens/04_conversation_screen.dart | E01 | ConversationScreen |
| lib/screens/05_proposal_screen.dart | E05 | ProposalScreen |
| lib/screens/06_file_box_screen.dart | D03 | FileBoxScreen |
| lib/screens/07_order_progress_screen.dart | E10 | OrderProgressScreen |
| lib/screens/08_seller_order_screen.dart | F01 | SellerOrderScreen |
| lib/screens/09_home_screen.dart | D01 | MyOrdersScreen |

09_home_screen.dart는 02_home_screen.dart와 구분해 내 주문(D01) 진입으로 배정했다. 실제 프로젝트의 09 화면 용도가 다르면 해당 파일의 연결 대상만 변경한다.

## 그대로 유지한 내용

69개 화면·대사·옵션·UI 동작은 lib/preview/screens에 보존했다. 주요 9개 화면은 요청 파일을 거쳐 진입하고, 추가 화면·팝업도 기존 라우팅으로 접근한다. 전체 UI 목록은 main.dart에 있다. 공통 상수·테마는 lib/app_constants.dart로 옮겼다. 공통 UI 구현은 lib/preview/widgets/ui_kit.dart에서 유지하며 요청 widgets 파일에서 재사용한다.

## 통합 시 주의

- 기존 프로젝트의 실제 lib 파일은 제공받지 않았다. 모델 필드·생성자·메서드는 기존 코드와 대조가 필요한 기본 틀이다.
- data/add_memory.dart와 저장소 계약은 준비했지만 preview UI의 상태와 연결하지 않았다. 기능 통합 완료로 간주하지 않는다.
- services/auth_service.dart는 모의 역할 전환, firestore_service.dart와 storage_service.dart는 추상 계약이다. 실제 회원 인증·DB·파일 업로드 구현이 아니다.
- 기존 firebase_options.dart를 이 안내 파일로 덮어쓰지 않는다. 기존 프로젝트의 실제 설정과 초기화 코드를 유지한다.
- 기존 main.dart·pubspec.yaml도 통째로 덮어쓰지 말고 라우팅·assets·공통 테마를 대조해 병합한다.
- 기존 모델/서비스와 이름이 겹치면 원래 구현을 유지하고 UI에 맞춰 어댑터를 연결한다.

## 검증

상대 import/export 경로와 주요 화면 연결·전체 69개 화면 보존을 정적으로 확인한다. Flutter SDK가 없어 analyze·실행·렌더링 검증은 미실행이다.
