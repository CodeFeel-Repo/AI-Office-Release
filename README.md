# CodeFeel AI Office · Release

JavaFX로 만든 Windows x64용 AI 계정 연결·사용량 관리 앱의 배포 저장소입니다.

[최신 배포 Release](https://github.com/CodeFeel-Repo/AI-Office-Release/releases/latest) · [Releases](https://github.com/CodeFeel-Repo/AI-Office-Release/releases) · [소스 프로젝트](https://github.com/CodeFeel-Repo/AI-Office)

현재 배포 버전은 **1.0.8**, Java 런타임을 제외한 약 10.16MiB의 **EXE + 상대경로 LNK 배포본**입니다. `CodeFeel AI Office.lnk`는 같은 폴더의 EXE를 실행합니다. javaw.exe 직접 실행 바로가기·BAT·CMD·실행 설정 스크립트는 없습니다. 최신 정식 Release의 Windows x64 ZIP을 내려받으세요. EXE 자동 업데이트 기능은 1.0.2부터 포함됩니다.

## 실행 환경

| 항목 | 요구 사항 |
| --- | --- |
| 운영체제 | Windows 10/11 x64 |
| EXE 실행 환경 | .NET Framework 4.8 이상 |
| Java | 별도로 설치한 Java 17 이상(x64) |
| Java 탐색 | JAVA_HOME·PATH·Java 등록 정보·일반적인 설치 폴더. 특수한 위치는 JAVA_HOME 지정 |
| 실행 방식 | EXE 또는 같은 폴더의 상대경로 LNK 실행 |
| 파일 유지 | LNK·EXE·JAR·lib를 함께 유지 |
| ChatGPT 연결 | 공식 Codex CLI 설치 및 ChatGPT 계정 인증 |
| Gemini 연결 | 공용 Antigravity CLI(`agy.exe`) 설치 및 Google 계정 인증 |
| 네트워크 | 계정 인증·사용량 조회·머리글 생성 시 인터넷 연결 |

JavaFX와 Gson은 `lib`에, SQLite Windows x64 드라이버와 라이선스는 앱 JAR에 포함되어 있습니다. Java 런타임·CLI 실행 파일·개인 로그인 정보는 동봉하지 않습니다.

## 다운로드 및 실행

1. [최신 Release](https://github.com/CodeFeel-Repo/AI-Office-Release/releases/latest)에서 `AI-Office-Release-<버전>-windows-x64.zip`을 다운로드합니다. 자동 업데이트용 ZIP은 Release 자산입니다.
2. ZIP 전체를 원하는 로컬 폴더에 압축 해제합니다. LNK·EXE·JAR·`lib`를 함께 유지하세요.
3. Java 17 이상(x64)을 별도로 설치합니다.
4. `CodeFeel AI Office.lnk` 또는 `CodeFeel AI Office.exe`를 실행합니다. 필요한 경우 브라우저에서 계정 로그인을 완료합니다.

실행 구조는 **LNK → `.\CodeFeel AI Office.exe` → 설치된 Java → 앱 JAR**입니다. LNK는 javaw.exe를 직접 실행하지 않으며 고정된 시작 위치나 JVM 인수를 저장하지 않습니다. EXE는 자신의 위치를 기준으로 앱과 라이브러리 경로를 구성하므로 호출 시 작업 폴더에 의존하지 않습니다.

**폴더 전체를 이동하면 시작 위치를 수정할 필요가 없습니다.** LNK만 바탕화면 등으로 꺼내지 말고 LNK·EXE·앱 JAR·lib를 같은 구성으로 유지하세요. EXE 하나만 복사하는 단일 파일 배포는 아닙니다. ZIP 안에서 직접 실행하지 말고 전체를 압축 해제하세요.

EXE는 JAVA_HOME·PATH·Java 등록 정보·일반적인 설치 폴더에서 Java를 탐색하고 버전과 x64 여부를 확인합니다. 일반적인 설치에서는 JAVA_HOME 설정이 필수는 아닙니다. 특수한 설치 위치를 찾지 못하면 JAVA_HOME을 해당 PC의 Java 설치 폴더로 설정한 뒤 다시 실행하세요.

## 작업표시줄 고정

EXE·JavaFX 프로세스·메인 창·바로가기는 **CodeFeel.AIOffice** AppUserModelID와 같은 아이콘을 사용합니다. 앱 실행 시 사용자 시작 메뉴에도 같은 ID·아이콘의 EXE 바로가기를 등록합니다. 실행 중인 앱 아이콘을 우클릭해 **작업표시줄에 고정**한 뒤 종료·재실행하세요. 앱은 자동 고정하거나 기존 고정을 해제하지 않습니다.

이전 버전의 Java/javaw.exe 자체를 고정했다면 그 고정을 한 번 해제하고 새 앱 아이콘을 고정합니다. 고정한 뒤 설치 폴더 경로와 EXE 이름을 유지하세요. 업데이트는 같은 경로에 파일을 교체하며 새 업데이트기는 기존 배포 LNK와 작업표시줄 고정 파일을 보존합니다. 폴더를 이동하면 새 위치에서 다시 고정해야 합니다.

1.0.4 이하의 업데이트기는 이번 배포 LNK를 한 번 교체할 수 있습니다. 기존 LNK 보존 기능은 1.0.5 이상 업데이트기부터 적용됩니다. 동일 설치 폴더의 중복 앱 실행은 기존 잠금으로 제한합니다. 임시 업데이트 창은 작업표시줄에 표시하지 않습니다.

JNI Windows 구성 요소와 PNG는 JAR 내부에, ICO는 EXE에 포함했습니다. Java 런타임은 포함하지 않았습니다. 작업표시줄의 실제 그룹화·고정·다시 실행·업데이트 후 유지 여부는 **휴먼 테스트 대기** 상태입니다. 컴파일·파일 해시·형식·아이콘·바로가기 메타데이터만 확인했으며 AI가 앱·고정·자동 업데이트를 실행하지 않았습니다.

## 자동 업데이트

EXE 실행 시 [최신 Release API](https://api.github.com/repos/CodeFeel-Repo/AI-Office-Release/releases/latest)를 조회해 현재보다 높은 정식 버전을 찾습니다. ZIP과 내부 파일의 SHA-256·버전·구성을 확인한 뒤 파일을 교체하고 앱을 다시 시작합니다. 확인·다운로드 중 **이번에는 건너뛰기**로 기존 버전을 실행할 수 있습니다. 인터넷 연결 실패 시 현재 버전으로 실행하며, 교체 오류는 백업으로 복원합니다.

자동 업데이트가 없는 기존 EXE는 **이번 배포본으로 폴더 전체를 한 번 직접 교체**해야 합니다. 로그인 정보·시스템 Java·공용 CLI는 업데이트하지 않습니다. 설치 폴더와 LOCALAPPDATA 쓰기 권한이 필요하며 관리자 권한을 자동 요청하지 않습니다. 업데이트 중 생긴 `.codefeel-update` 폴더는 임의로 삭제하지 마세요.

`update-manifest.json`을 EXE·JAR·lib와 함께 유지하세요. 다음 배포도 버전을 높이고 같은 버전 태그와 `AI-Office-Release-<버전>-windows-x64.zip` 자산을 정식 Release로 게시해야 합니다. main 업로드만으로 자동 업데이트되지 않습니다.

상단 CodeFeel AI Office 이름 바로 오른쪽에 실행 중인 앱 버전을 표시합니다. 이 배포본의 표시는 v1.0.8이며 pom.xml에서 준비한 JAR 버전 정보·EXE 메타데이터·업데이트 검증 목록과 일치합니다.

## 블로그 자동화

왼쪽 **블로그 → 자동화**에서 H1 제목과 로그인된 AI 모델을 선택한 뒤 **포스팅 / 생성하기**(두 줄)를 누르면 미리보기의 머리글 박스에 도입 문단을 생성합니다. ChatGPT는 공식 Codex 연결, Gemini는 공용 Antigravity ACP 연결을 재사용합니다. 생성 중 중앙 로딩 레이어를 표시하고, 완료 후 현재 연결된 ChatGPT·Gemini 사용량을 새로고침합니다.

모델 목록은 계정이 제공하는 실제 모델을 서비스별 성능 안내 기준으로 정렬합니다. 모델 선택 아래 원형에는 각 서비스의 남은 사용량 %를 표시합니다. 같은 너비의 **초기화** 버튼은 생성 결과·완료/오류 안내·미리보기 스크롤을 초기화하고 H1·모델·입력 옵션은 유지합니다. H2 본문·이미지 생성·업로드·블로그 게시·생성 이력 저장은 아직 연결하지 않았습니다. 캐릭터·글 길이·톤 옵션은 현재 화면 선택만 유지합니다.

실제 모델 이용·머리글 생성·계정 한도 갱신·초기화·반응형 화면 확인은 휴먼 테스트 대기입니다. 컴파일·패키징 및 파일·메타데이터만 검사했습니다. 앱·CLI·인증·AI 생성·고정·자동 업데이트 기능은 AI가 실행하지 않았습니다.

## 네이버 키워드 도구와 설정

왼쪽 트리 메뉴의 키워드 도구에서 연관 키워드와 PC·모바일 검색수·광고 지표를 조회합니다. 정렬·결과 필터·연관 키워드 포함 선택·복사·CSV 저장을 제공합니다. 검색광고 계정에서 발급받은 고객 ID·API Key·Secret Key가 필요합니다.

설정에서 사용자 비밀번호를 만든 뒤 세 인증 값을 암호화하여 저장하면 이후 실행부터 자동으로 불러와 사용합니다. 기존 DB는 기존 비밀번호로 한 번만 불러오면 자동 사용을 준비합니다. 비밀번호 길이·문자 조합 제한은 없고 확인 일치 검사는 유지합니다. Windows 계정·DPAPI·자격 증명 관리자는 사용하지 않습니다.

DB는 `%LOCALAPPDATA%\CodeFeel\settings\settings.db`, 자동 사용용 복호화 키는 같은 폴더의 `settings.key`입니다. **DB와 키 파일을 함께 가진 사람은 인증 정보를 복호화할 수 있습니다.** 개인 DB·키는 배포와 업데이트에 넣지 않습니다. 다른 PC로 옮길 때는 앱을 종료한 뒤 두 파일을 별도로 옮기세요.

v1.0.7은 시계 크기를 고정하고 전원 모드 설명 영역을 확보해 시간 갱신·마우스 이동에 따른 상단 흔들림을 방지하도록 구성했습니다. 실제 앱·조회·저장·재실행·고정·자동 업데이트 동작 검증은 휴먼 테스트 대기입니다.

## 주요 기능

- 상단 앱 이름 오른쪽에 실행 중인 버전 표시
- ChatGPT 계정으로 공식 Codex CLI 연결
- Google 계정으로 공용 Antigravity CLI의 Gemini 연결
- 앱 시작 시 저장된 인증 확인과 사용량 자동 조회
- 사용량 가로 막대와 연결 해제·새로고침 아이콘
- 어두운 테마, 창 크기에 맞춘 배치, 시작 로딩 창
- 메인 로딩 창은 화면 준비만 담당하며 AI 인증 완료를 기다리지 않음
- ChatGPT·Gemini 이름 옆에서 각 연결·인증·사용량 조회 상태를 로딩 아이콘으로 표시
- 상단 절전 버튼 왼쪽에 날짜 위·시간 아래의 두 줄 24시간제 시계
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

배포 폴더는 아래 **10개 파일**, 약 **10.16MiB**입니다. `README.md`는 별도의 저장소 안내문입니다.

```text
AI-Office_Release/
├── CodeFeel AI Office.lnk
├── CodeFeel AI Office.exe
├── CodeFeel-AI-Office.jar
├── Gson-LICENSE.txt
├── README.txt
├── update-manifest.json
└── lib/
    ├── gson-2.11.0.jar
    └── javafx/
        ├── javafx-base-17.0.17-win.jar
        ├── javafx-controls-17.0.17-win.jar
        └── javafx-graphics-17.0.17-win.jar
```

시계는 위쪽 날짜(YYYY-MM-DD)와 아래쪽 시간(HH:MM:SS)의 두 줄로 가운데 정렬해 표시합니다. 같은 시점의 PC 시간으로 소수초 없이 1초마다 함께 갱신하고, 좁은 창에서는 시계·절전 버튼 묶음을 브랜드 아래 줄에 배치합니다. 최소화 중에는 갱신을 멈추고 복원 시 현재 시간으로 표시합니다.

## 문제 해결과 휴먼 테스트

- Java를 찾지 못하면 Java 17 이상(x64) 설치 여부를 확인하세요. 특수한 설치 위치는 JAVA_HOME을 해당 Java 폴더로 설정하세요.
- 필수 파일이 없으면 ZIP 전체 압축 해제 여부와 LNK·EXE·앱 JAR·`lib` 구성을 확인하세요. LNK는 같은 폴더의 EXE를 찾아야 합니다.
- CLI가 없으면 각 계정 카드의 오류와 설치·경로 안내를 확인하세요. 설치·환경 변수 변경 후 앱을 다시 실행합니다.
- Home 막대는 사용한 비율, 자동화 원형은 남은 비율입니다. 원형은 확인된 한도 중 가장 낮은 잔여 비율을 표시하며 조회 불가는 `—`로 구분합니다.

컴파일·패키징·PE 형식·파일 및 바로가기 메타데이터 확인만 수행했습니다. AI는 EXE·앱·CLI 실행·로그인·전원 명령·자동 기능 테스트를 수행하지 않았습니다. 다른 PC에서의 앱 표시·계정 연결·사용량 조회와 폴더 이동 후 EXE·LNK 실행은 사용자가 직접 확인하세요.
