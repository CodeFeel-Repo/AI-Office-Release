# CodeFeel AI Office · Release

JavaFX로 만든 Windows x64용 AI 계정 연결·사용량 관리 앱의 배포 저장소입니다.

[최신 배포 파일 ZIP](https://github.com/CodeFeel-Repo/AI-Office-Release/archive/refs/heads/main.zip) · [기존 Releases](https://github.com/CodeFeel-Repo/AI-Office-Release/releases) · [소스 프로젝트](https://github.com/CodeFeel-Repo/AI-Office)

현재 main은 **Java 런타임을 제외한 약 9MiB의 LNK 배포본**입니다. `CodeFeel AI Office.lnk`가 설치된 `javaw.exe`를 직접 실행합니다. BAT·CMD·EXE·실행 설정 스크립트는 없습니다. 기존 v1.0.1 Release ZIP은 이번 업로드로 갱신되지 않으므로 위의 최신 ZIP을 받으세요.

## 실행 환경

| 항목 | 요구 사항 |
| --- | --- |
| 운영체제 | Windows 10/11 x64 |
| Java | 별도로 설치한 Java 17 이상(x64) |
| Java 설정 | JAVA_HOME을 해당 PC의 Java 설치 폴더로 설정 |
| 실행 방식 | 파일 탐색기에서 배포 폴더 안의 LNK 직접 더블클릭 |
| 파일 유지 | LNK·JAR·lib를 함께 유지 |
| ChatGPT 연결 | 공식 Codex CLI 설치 및 ChatGPT 계정 인증 |
| Gemini 연결 | 공용 Antigravity CLI(`agy.exe`) 설치 및 Google 계정 인증 |
| 네트워크 | 계정 인증·사용량 조회 시 인터넷 연결 |

JavaFX와 Gson은 `lib`에 포함되어 있습니다. Java 런타임·CLI 실행 파일·개인 로그인 정보는 동봉하지 않습니다.

## 다운로드 및 실행

1. [최신 ZIP](https://github.com/CodeFeel-Repo/AI-Office-Release/archive/refs/heads/main.zip)을 다운로드합니다. 저장소의 **Code > Download ZIP**도 같은 파일입니다.
2. ZIP 전체를 원하는 로컬 폴더에 압축 해제합니다. LNK·JAR·`lib`를 함께 유지하세요.
3. Java 17 이상(x64)을 별도로 설치합니다.
4. `JAVA_HOME`을 Java 설치 폴더로 설정합니다. `bin`이나 `javaw.exe`까지 붙이지 않습니다. 새로 설정했다면 로그아웃·로그인하여 탐색기에 적용하세요.
5. **파일 탐색기에서 배포 폴더를 열고 그 안의 `CodeFeel AI Office.lnk`를 직접 실행**합니다. 필요한 경우 브라우저에서 계정 로그인을 완료합니다.

LNK 실행 대상은 **`%JAVA_HOME%\bin\javaw.exe`**입니다. 앱은 `.\CodeFeel-AI-Office.jar`, 라이브러리는 `.\lib\...` 상대경로로 지정하며 고정된 **시작 위치는 비워 둡니다**. 제작 PC의 배포 폴더를 고정하지 않지만, Java 실행 대상 자체가 파일 상대경로인 구성은 아닙니다.

**상대경로는 호출 시 작업 폴더에 의존합니다.** LNK만 바탕화면으로 옮기거나 시작 메뉴·작업표시줄에 고정하거나 다른 프로그램에서 호출하면 JAR를 찾지 못할 수 있습니다. 모든 호출 방식에서 자동으로 위치를 추적하는 완전한 상대경로 구성은 아닙니다. 그런 경우 LNK 속성의 **시작 위치**를 실제 배포 폴더로 지정할 수 있지만, 그 설정은 절대경로입니다. ZIP 안에서 직접 실행하지 마세요.

## 주요 기능

- ChatGPT 계정으로 공식 Codex CLI 연결
- Google 계정으로 공용 Antigravity CLI의 Gemini 연결
- 앱 시작 시 저장된 인증 확인과 사용량 자동 조회
- 사용량 가로 막대와 연결 해제·새로고침 아이콘
- 어두운 테마, 창 크기에 맞춘 배치, 시작 로딩 창
- 메인 로딩 창은 화면 준비만 담당하며 AI 인증 완료를 기다리지 않음
- ChatGPT·Gemini 이름 옆에서 각 연결·인증·사용량 조회 상태를 로딩 아이콘으로 표시
- 상단 S0·S0 Idle·S1·S2·S3·S4·S5 전원 아이콘과 실행 확인창

Home은 계정 연결과 사용량 확인 화면입니다. 메시지 입력·대화 기능은 제공하지 않습니다. 전원 기능은 해당 PC의 Windows 지원 여부와 권한에 따르며 확인창에서 사용자가 요청할 때만 실행합니다.

## 공용 CLI 연결

### ChatGPT · Codex

[공식 Codex CLI 안내](https://developers.openai.com/codex/cli/)에 따라 설치합니다. 앱은 `CODEFEEL_CODEX_PATH`, PATH와 기본 npm 설치 위치, 사용자 홈의 `.local\bin`에서 Codex CLI를 찾습니다. API 키 대신 공식 CLI의 ChatGPT 계정 인증을 사용합니다.

앱 전용 인증 프로필은 `%LOCALAPPDATA%\CodeFeel\codex`에 저장됩니다. ChatGPT 카드의 연결 해제는 이 앱 전용 프로필의 계정 인증도 해제합니다.

### Gemini · Antigravity

[공식 Antigravity CLI 설치 안내](https://antigravity.google/docs/getting-started#download-and-install)에 따라 설치합니다. 다음 순서로 공용 `agy.exe`를 찾습니다.

1. `CODEFEEL_ANTIGRAVITY_PATH`로 지정한 실행 파일
2. `%LOCALAPPDATA%\agy\bin\agy.exe`
3. PATH
4. 사용자 홈의 `.local\bin\agy.exe`

Gemini 로그인과 사용량 조회는 같은 탐색 로직을 사용합니다. Gemini 카드의 연결 해제는 이 앱의 연결만 종료하며 공유 계정 인증은 유지합니다. 앱이 CLI를 자동 설치하지는 않습니다.

브라우저가 열리지 않으면 **수동 로그인**을 사용하세요. 공식 CLI의 로그인 전용 흐름으로 Google 로그인 주소를 받고, 브라우저에 표시된 일회용 코드를 Home의 인증 코드란에 입력합니다. **로그인 창 다시 열기 / 로그인 주소 복사**로도 진행할 수 있습니다. `acp --login`을 지원하는 최신 공용 CLI가 필요합니다. 코드는 공식 CLI에 전달하며 계정 인증 완료 응답 후 연결됨으로 표시합니다. 인증 주소와 코드는 파일에 기록하지 않습니다.

## 배포 파일 구성

배포 폴더는 아래 **8개 파일**, 약 **9MiB**입니다. `README.md`는 별도의 저장소 안내문입니다.

```text
AI-Office_Release/
├── CodeFeel AI Office.lnk
├── CodeFeel-AI-Office.jar
├── Gson-LICENSE.txt
├── README.txt
└── lib/
    ├── gson-2.11.0.jar
    └── javafx/
        ├── javafx-base-17.0.17-win.jar
        ├── javafx-controls-17.0.17-win.jar
        └── javafx-graphics-17.0.17-win.jar
```

## 문제 해결과 휴먼 테스트

- Java를 찾지 못하면 Java 17 이상(x64) 설치 여부와 `%JAVA_HOME%\bin\javaw.exe`의 존재를 확인하세요.
- JAR를 찾지 못하면 ZIP 전체 압축 해제 여부, LNK·앱 JAR·`lib` 구성, 호출 시 작업 폴더를 확인하세요. 탐색기에서 배포 폴더 안의 LNK를 직접 실행하는 조건입니다.
- CLI가 없으면 각 계정 카드의 오류와 설치·경로 안내를 확인하세요. 설치·환경 변수 변경 후 앱을 다시 실행합니다.
- 사용량은 한도 대비 **사용한 비율**이며 잔여량이 아닙니다. 조회 실패는 `조회 불가`로 표시합니다.

컴파일·패키징·파일 및 바로가기 메타데이터 확인만 수행했습니다. AI는 앱·CLI 실행·로그인·전원 명령·자동 기능 테스트를 수행하지 않았습니다. 다른 PC에서의 앱 표시·계정 연결·사용량 조회와 폴더 이동 후 실행은 사용자가 직접 확인하세요.
