# 작업 규칙

junorion 의 앱 개발 템플릿([app-template](https://github.com/junorion/app-template))에서
만든 저장소다. 앱 하나 = 저장소 하나. 로컬 위치는 `~/app_development/<앱-id>/` (맥미니).
모든 앱은 **Flutter 하나로 Android·iOS 를 함께** 만든다. 플랫폼마다 달라야 하는 것만 따로 처리한다("플랫폼 차이" 절).

## 언어

- 대화, 질문, 보고, 커밋 메시지는 모두 한국어로 한다. 응답 문체는 `.claude/output-styles/natural-korean.md`.
- 경로, 명령어, 식별자, 라이브러리 이름, 로그 인용은 원문 그대로 둔다.
- 커밋 메시지: 첫 줄에 사용자에게 보이는 결과를 한국어로 쓰고, 이유가 diff 로 드러나지 않으면
  빈 줄 뒤에 짧게 적는다. `feat:` 같은 접두사는 쓰지 않는다.

## 구조

| 경로 | 내용 |
|---|---|
| `app/` | Flutter 프로젝트 (`flutter create` + `flutter-app` 의 `apply.sh`). `lib/` 이 앱 전체, `android/`·`ios/` 는 플랫폼 껍데기 |
| `app/test/` | `flutter test` — 로직 테스트, 골든 스크린샷(`screenshot_test.dart`) |
| `store/` | 아이콘 원본 `icon.html`(`app-icon`), 스토어 자료·출시 문서(`play-release`) |
| `BACKLOG.md` | 작은 할 일 목록 |
| `PRODUCT.md` | 앱이 무엇이고 누구를 위한 것인지 (`define-product` 가 만든다) |
| `docs/specs/<slug>/spec.md` | 기능 덩어리 하나의 확정된 스펙과 인수 기준 (`shape-idea` 가 만든다) |
| `docs/decisions/` | 다음 작업도 따라야 할 확정된 결정 (`project-knowledge`) |
| `docs/follow-ups/` | 발견했지만 이번에 고치지 않은 문제, 한 파일에 하나 (`project-knowledge`) |
| `GLOSSARY.md` | 이 앱에서 정한 용어 (`project-knowledge`) |

`PRODUCT.md` 와 `docs/` 는 처음부터 만들어 두지 않는다. 해당 skill 이 필요할 때 만든다.

## 아키텍처 원칙

코드가 단일 파일을 넘어서면 모든 구조 판단은 아래 다섯 가지를 기준으로 한다.
세부 규칙이 없을 때도 이 원칙을 만족하는 쪽을 고른다.

1. 코드는 기술 종류가 아니라 비즈니스 의미 단위로 묶는다.
2. 의존성은 한 방향(위에서 아래)으로만 흐른다.
3. 같은 급의 모듈은 서로를 모른다. 조합은 상위에서 한다.
4. 모듈은 공개 API 로만 노출한다. 내부는 언제든 바꿀 수 있다.
5. 공유 코드는 예상만으로 만들지 않는다. 실제 중복이 확인되면 그때 아래로 추출한다.
   이 템플릿에 무엇을 올릴지도 같은 기준이다.

## 일하는 흐름: 크기에 따라 고른다

| 요청 | 흐름 |
|---|---|
| 버그, 문구·색 수정, 작은 기능 하나 | `BACKLOG.md` 에 등록하고 위에서부터 하나씩. 구체적인 항목은 묻지 말고 진행 |
| 새 앱, 앱 방향 변경 | `define-product` → `PRODUCT.md` |
| 여러 화면·상태에 걸친 기능 덩어리, 결정할 것이 많은 기능 | `shape-idea` → `docs/specs/<slug>/spec.md` → (결과가 여럿이면 `split-into-tasks`) → `implement` |
| 화면 모양을 정해야 할 때 | `build-prototype` 으로 더미 데이터 시안을 만들어 고르게 한다 |
| 큰 결과를 넘기기 전 사용자가 직접 확인하고 싶을 때 | `human-review` |

- 범위가 열려 있거나 되돌리기 어려운 것(서버·계정·광고·결제, 스토어 신고에 영향, 패키지명)은
  어느 흐름이든 확인을 받는다.
- 한 항목 = 검증 → 커밋 → push → 상태 갱신(백로그 표 또는 스펙의 task 상태).
- 이미 출시된 동작과 스펙이 어긋나면 `babysit-specs`, 문서끼리 어긋나면 `maintain-project-context`.

## 검증과 리뷰 예산

혼자 만드는 앱이다. 동작하는 결과가 코드 완결성보다 우선이고, 품질은 실제로 돌려 본 결과로 증명한다.
skill 본문이 더 강한 리뷰를 요구해도 이 예산이 우선한다.

- 커밋 전 `app/` 에서 `flutter analyze` 와 `flutter test`. 화면 변경은 골든 스크린샷(`flutter-app`)으로
  라이트·다크, 한국어·영어를 눈으로 확인한다.
- 실기기에서만 볼 수 있는 것(터치 감, 진동, 권한 창, 백그라운드 동작, iOS 제스처)은 그렇다고 밝히고
  사용자에게 확인을 부탁한다. 한 플랫폼에서만 확인했으면 어느 쪽인지 적는다.
- 자동 코드 리뷰는 `implement` 한 번에 최대 1회, `code-review low` 로만 돌린다.
  리뷰어를 부를 수 없으면 그 사실만 적고 완료로 본다.
- 지적 중 인수 기준을 깨거나 주 경로가 실제로 깨지는 것만 고친다. 나머지는
  `docs/follow-ups/` 에 남기고 재리뷰는 하지 않는다.
- 스펙이 요구하지 않은 보안 하드닝, 엣지 케이스, 성능 방어는 범위 밖이다.

## 기록과 백업

- **백업**: 의미 있는 단위마다 커밋하고 `git push` (SSH, `git@github.com:junorion/<앱-id>.git`).
  혼자 쓰는 저장소라 PR 없이 main 에 바로 올린다.
- **비밀정보 금지**: ID/비밀번호·API 키·토큰·서명 키는 커밋하지 않는다. 새 종류의 설정
  파일을 추가하면 `.gitignore` 에 걸리는지 먼저 확인한다. 서명 키는 `~/keystores/` (저장소 밖).
- **사용자에게 조작을 부탁할 때**: 단계마다 어느 기기(PC 브라우저 / 태블릿 / 폰)에서 하는
  일인지, 붙여넣을 정확한 주소와 버튼 이름을 적는다. `curl` 등으로 내가 먼저 확인할 수
  있는 것은 묻기 전에 확인한다.

## 디자인 원칙

- 앱마다 이름·성격에 맞는 방향을 먼저 정한다. 이전 앱의 스타일을 기본값으로 삼지 않는다.
- 이모지·유니코드 글리프 금지(기기마다 달라 보인다). 아이콘은 앱에 넣은 SVG·아이콘 글꼴·`CustomPainter`.
- 색·글꼴·간격은 `ThemeData`·`ThemeExtension` 토큰으로만. 위젯에 `Color(0x…)` 를 직접 쓰지 않는다.
  라이트/다크 둘 다 확인한다.
- 상태가 바뀔 때 위젯을 통째로 갈아 끼우지 말고 암시적 애니메이션(`AnimatedContainer` 등)과 안정된 `key` 로
  전이를 살린다.
- loading, empty, error, disabled 상태를 정상 화면과 함께 설계한다.
- 터치 대상 48dp 이상, `MediaQuery.disableAnimations` 존중, 짧은 진동 피드백(`HapticFeedback`).
- 화면은 `SafeArea` 로 상태바·노치·홈 인디케이터·내비게이션 바를 피한다.
- 기본은 두 플랫폼에서 같은 모양. OS 가 모양을 정하는 UI(시스템 시트, 알림 카드)보다 Flutter 화면을 고른다.

## 플랫폼 차이

기본은 공통 Dart 코드 하나다. 플랫폼마다 달라야 할 때만 아래 순서로 처리한다.

1. 공식·검증된 플러그인이 있으면 쓴다(광고, 결제, 권한, 알림 등).
2. 없으면 `lib/platform/<기능>/` 에 공개 API 를 두고, 그 안에서 `MethodChannel` 로 `android/`(Kotlin)·`ios/`(Swift)
   구현을 부른다. 화면 코드 곳곳에 `Platform.isIOS` 분기를 흩뿌리지 않는다.
3. 처리한 플랫폼 이슈와 이유는 `docs/decisions/` 에 남긴다(`project-knowledge`).

자주 걸리는 차이:
- **권한 문구**: iOS 는 `Info.plist` 의 `NS…UsageDescription` 이 없으면 권한을 요청하는 순간 앱이 죽고 심사에서 거절된다.
  Android 는 `AndroidManifest.xml`. 권한을 더하면 둘 다 고친다.
- **뒤로 가기**: Android 는 시스템 뒤로 가기(`PopScope`), iOS 는 화면 가장자리 스와이프. 둘 다 확인한다.
- **결제·광고**: 디지털 상품은 각 스토어 인앱결제만 된다. iOS 광고는 ATT(추적 동의) 창이 필요하다(`ads`).
- **백그라운드 동작**: Android 는 포그라운드 서비스와 Play 신고, iOS 는 Background Modes 와 심사 설명이 따로 필요하다.

## skill

| 묶음 | skill |
|---|---|
| 앱 공통 | `new-app` `flutter-app` `device` `app-icon` `play-release` `ads` |
| 개발 흐름 | `define-product` `shape-idea` `split-into-tasks` `implement` `babysit-specs` `human-review` |
| 지식·도구 | `project-knowledge` `maintain-project-context` `tdd` `build-prototype` `explain-visually` `commit` |

개발 흐름·지식·도구 skill 은 [toy-crane/skills](https://github.com/toy-crane/skills) (MIT) 에서
가져왔다. `commit` 은 한국어 커밋 메시지로 고쳤다. 원본의 Next.js·shadcn·Supabase 전용 skill,
skills CLI 관리용 skill, PR·worktree 흐름 skill 은 넣지 않았다.
