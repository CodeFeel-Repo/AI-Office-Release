CodeFeel AI Office - Java 런타임 제외 EXE + 상대경로 LNK 배포판

실행하기
1. 배포 폴더 전체를 원하는 로컬 폴더에 복사하거나 ZIP 전체를 압축 해제합니다.
2. CodeFeel AI Office.lnk 또는 CodeFeel AI Office.exe를 더블클릭합니다.

작업표시줄 고정
- 먼저 EXE 또는 배포 폴더의 LNK로 앱을 실행합니다.
- 실행 중인 작업표시줄 아이콘을 우클릭해 작업표시줄에 고정합니다.
- EXE·JavaFX 창·바로가기는 버전과 무관한 CodeFeel.AIOffice 앱 ID와 같은 아이콘을 사용합니다.
- EXE 실행 시 사용자 시작 메뉴에도 같은 앱 ID와 아이콘을 가진 EXE 바로가기를 등록합니다.
- 이전 버전의 javaw.exe/Java 아이콘을 고정했다면 한 번 해제하고 새 앱 아이콘을 고정하세요.
- 고정 후에는 배포 폴더 경로와 EXE 이름을 유지해야 합니다. 폴더 이동은 고정 해제 후 다시 고정하세요.
- Windows 정책으로 고정이 제한된 PC에서는 해당 정책이 적용됩니다. 앱은 자동으로 고정하지 않습니다.

실행 구조
CodeFeel AI Office.lnk → .\CodeFeel AI Office.exe → 설치된 Java → 앱 JAR
LNK는 javaw.exe를 직접 실행하지 않습니다.
LNK는 같은 폴더의 EXE를 상대 위치로 찾습니다. 고정된 시작 위치와 JVM 인수는 없습니다.
EXE는 자신의 폴더를 기준으로 앱 JAR와 lib 경로를 구성하므로 호출 시 작업 폴더에 의존하지 않습니다.
배포 폴더 전체를 옮겨도 시작 위치를 수정할 필요가 없습니다.
LNK만 바탕화면 등으로 꺼내지 마세요. LNK·EXE·앱 JAR·lib를 함께 유지해야 합니다.
EXE 하나만 복사해 실행하는 단일 파일 배포는 아닙니다. ZIP 안에서 직접 실행하지 마세요.

다른 PC에서 실행하는 조건
- Windows 10/11 x64 및 .NET Framework 4.8 이상
- Java 17 이상(x64)을 별도로 설치해야 합니다. Java 런타임은 동봉하지 않습니다.
- EXE는 JAVA_HOME, PATH, Java 등록 정보, 일반적인 설치 폴더에서 Java를 탐색합니다.
- 일반적인 설치는 JAVA_HOME 설정이 필수는 아닙니다.
- 특수한 설치 위치를 찾지 못하면 JAVA_HOME을 Java 설치 폴더로 설정한 뒤 다시 실행하세요.
- Java가 없거나 필수 파일이 빠졌거나 시작에 실패하면 오류 안내를 표시합니다.
- 계정 설정을 저장할 수 있도록 사용자 LOCALAPPDATA 폴더 접근 권한이 필요합니다.

파일 구성
CodeFeel AI Office.lnk
CodeFeel AI Office.exe
CodeFeel-AI-Office.jar
lib\gson-2.11.0.jar
lib\javafx\javafx-base-17.0.17-win.jar
lib\javafx\javafx-controls-17.0.17-win.jar
lib\javafx\javafx-graphics-17.0.17-win.jar
Gson-LICENSE.txt
README.txt
update-manifest.json
총 10개 파일입니다. BAT·CMD·실행용 PS1·Java 런타임을 동봉하지 않습니다.

자동 업데이트
- EXE 실행 시 https://api.github.com/repos/CodeFeel-Repo/AI-Office-Release/releases/latest 를 확인합니다.
- 새 정식 버전의 ZIP을 검증하고 파일을 교체한 뒤 앱을 다시 시작합니다.
- 확인·다운로드 중 '이번에는 건너뛰기'로 기존 버전을 실행할 수 있습니다.
- 인터넷 연결 실패 시 기존 버전으로 실행하며, 교체 오류 시 이전 파일로 복원합니다.
- 설치 폴더에 쓰기 권한이 필요합니다. 관리자 권한을 자동 요청하지 않습니다.
- 로그인 정보와 PC에 설치된 Java·Codex·Antigravity CLI는 업데이트하지 않습니다.
- 교체 중 강제 종료된 경우 다음 실행에서 복원을 시도합니다. .codefeel-update 폴더를 임의로 지우지 마세요.
- 기존 자동 업데이트 미지원 EXE는 새 배포본으로 한 번 직접 교체해야 합니다.
- 자동 업데이트는 기존 배포 폴더의 LNK와 사용자가 고정한 바로가기를 보존합니다.
- 동일 경로의 EXE와 아이콘을 교체하고 시작 메뉴 바로가기를 갱신하므로 이후 버전에도 같은 고정을 사용합니다.

계정 연결
- v1.0.7: 왼쪽 트리 메뉴, 네이버 키워드 조회·필터·연관 키워드 선택·복사·CSV 저장과 암호화 설정을 포함합니다.
- 네이버 키워드 도구는 설정에 한 번 저장한 인증 정보를 재실행 후 자동으로 불러와 사용합니다.
- 설정: 사용자 비밀번호를 만든 뒤 네이버 고객 ID·API Key·Secret Key를 암호화하여 저장할 수 있습니다.
- 저장 파일은 %LOCALAPPDATA%\CodeFeel\settings\settings.db와 settings.key이며 다음 실행부터 자동 사용합니다.
- 기존 DB는 처음 한 번만 기존 비밀번호로 불러오면 됩니다. Windows 계정 인증·DPAPI는 사용하지 않습니다.
- 자동 사용 키는 로컬 파일에 보관하므로 DB와 키 파일을 함께 가진 사람은 인증 정보를 복호화할 수 있습니다.
- SQLite 드라이버와 원본 라이선스는 앱 JAR 안에 포함합니다. 개인 DB와 키 파일은 배포·업데이트 대상이 아닙니다.
- ChatGPT: 해당 PC에 공식 Codex CLI 설치 및 ChatGPT 계정 인증
- Gemini: 해당 PC에 최신 공용 Antigravity CLI 설치 및 Google 계정 인증
- Gemini 브라우저가 열리지 않으면 수동 로그인 → Google 인증 → 일회용 코드 입력을 사용합니다.
- 로그인·사용량 조회에는 인터넷 연결이 필요합니다. 개인 로그인 정보와 CLI 실행 파일은 동봉하지 않습니다.

상단 버전 및 시계
- CodeFeel AI Office 이름 바로 오른쪽에 실행 중인 앱의 버전을 표시합니다.
- 버전은 빌드 시 pom.xml에서 읽어 JAR의 버전 정보에 반영합니다.
- 절전 버튼 왼쪽에 PC 시간 기준의 24시간제 시계를 표시합니다.
- 두 줄 표시: 위쪽 YYYY-MM-DD 날짜, 아래쪽 HH:MM:SS 시간입니다.
- 날짜와 시간을 가운데 정렬하며 소수초 없이 1초마다 함께 갱신합니다.
- 좁은 창에서는 시계·절전 버튼 묶음을 브랜드 아래 줄로 배치합니다.

배포 생성 시 컴파일·패키징과 파일 구성·해시·바로가기 메타데이터만 확인합니다.
AI는 앱·EXE·CLI·실제 인증·전원 명령·업데이트 기능 테스트를 실행하지 않습니다.
휴먼 테스트: 다른 Windows x64 PC에서 전체 폴더를 복사해 EXE와 LNK를 각각 실행하고,
앱 표시·로그인·사용량 조회를 확인하세요. 폴더를 이동한 뒤에도 두 실행 방법을 직접 확인하세요.
상단 시계의 위치·날짜·24시간제 표시·최소화 후 복원도 사람이 직접 확인하세요.
상단 버전이 update-manifest.json의 version과 일치하는지도 직접 확인하세요.
작업표시줄 고정 후 종료·재실행, 아이콘 한 개로 그룹화, 더 높은 버전 업데이트 후 같은 고정으로 실행되는지도 직접 확인하세요.
