#!/usr/bin/env bash
# 템플릿에서 막 만든 저장소를 새 Flutter 앱으로 바꾼다. 한 번 실행하면 이 파일은 지워진다.
#
#   ./init.sh <앱-id> "<한국어 이름>" "<영어 짧은 이름>"
#   ./init.sh tetris "블록 쌓기" "Blocks"
#
# 앱-id 는 영문 소문자로 시작하고 소문자·숫자만 쓴다. 저장소 이름, Dart 패키지 이름,
# 안드로이드 패키지·iOS 번들 ID(com.junorion.<앱-id>)에 쓰인다. 스토어에 한 번 올리면 바꿀 수 없다.
set -euo pipefail
cd "$(dirname "$0")"

if [ $# -ne 3 ]; then sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'; exit 1; fi
id=$1; ko=$2; en=$3
[[ $id =~ ^[a-z][a-z0-9]*$ ]] || { echo "앱-id 는 영문 소문자로 시작하는 소문자·숫자여야 합니다: $id"; exit 1; }
[ "$id" != myapp ] || { echo "myapp 은 템플릿 자리표시자입니다"; exit 1; }
command -v flutter >/dev/null || { echo "flutter 가 없습니다 (brew install --cask flutter)"; exit 1; }
[ ! -e app ] || { echo "app/ 이 이미 있습니다"; exit 1; }

flutter create --org com.junorion --project-name "$id" --platforms android,ios app
.claude/skills/flutter-app/templates/apply.sh app "$id" "$ko" "$en"

cat > README.md <<MD
# $ko

- 앱: \`app/\` — Flutter, Android·iOS (\`flutter-app\` skill)
- 스토어 자료: \`store/\` — 아이콘 원본 \`icon.html\` (\`app-icon\`), 출시 문서 (\`play-release\`)
- 할 일: [BACKLOG.md](BACKLOG.md)

[app-template](https://github.com/junorion/app-template) 템플릿에서 시작했다.
작업 규칙은 [CLAUDE.md](CLAUDE.md).
MD

git rm -q --cached init.sh 2>/dev/null || true
rm -f init.sh
echo "$ko ($id) 로 초기화했습니다. 다음: cd app && flutter analyze && flutter test"
