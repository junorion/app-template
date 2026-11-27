# app-template — 앱 개발 템플릿

junorion 의 앱을 시작할 때 쓰는 GitHub 템플릿 저장소다. 모든 앱은 **Flutter 하나로 Android·iOS** 를
함께 만들고, 플랫폼마다 달라야 하는 부분만 따로 처리한다. 앱 하나 = 저장소 하나.

## 새 앱 만들기

Claude Code 에서 `/new-app` 을 쓰거나, 맥에서 직접:

```sh
cd ~/app_development
gh repo create junorion/<앱-id> --private --template junorion/app-template --clone
cd <앱-id> && ./init.sh <앱-id> "<한국어 이름>" "<영어 짧은 이름>"
```

`init.sh` 가 `flutter create` 로 `app/` 을 만들고 `flutter-app` 스킬의 공통 설정(flavor, 서명, 앱 이름)을 입힌다.

## 들어 있는 것

| 경로 | 내용 |
|---|---|
| `store/icon.html` | 앱 아이콘 원본 (`app-icon` skill) |
| `CLAUDE.md` | 작업 규칙 (언어, 아키텍처 원칙, 크기별 작업 흐름, 검증·리뷰 예산, 디자인 원칙, 플랫폼 차이) |
| `BACKLOG.md` | 할 일 목록 틀 |
| `.claude/skills/` | 앱 공통 6개 + 개발 흐름·지식 12개 ([toy-crane/skills](https://github.com/toy-crane/skills), MIT) — 목록은 `CLAUDE.md` |
| `.claude/output-styles/`, `.claude/settings.json` | 응답 문체 `natural-korean` |
| `.claude/commands/` | `/project` `/save` |
| `init.sh` | 템플릿 → 새 앱 (Flutter 프로젝트 생성·공통 설정, 실행 후 스스로 지워짐) |

예전의 웹(PWA + WebView APK) 방식은 2026-11 에 뺐다. 필요하면 git 기록에서 꺼낸다.

## 템플릿 고치기

로컬 위치는 `~/app_development/app-template/`. 앱을 만들다 공통으로 쓸 만한 것이 생기면 이 저장소에
올린다. 이미 만든 앱에는 자동으로 퍼지지 않으므로 필요한 앱에 따로 옮긴다.
