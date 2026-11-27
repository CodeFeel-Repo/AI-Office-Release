CodeFeel AI Office - Windows x64 배포판

처음 실행하기
1. ZIP 전체를 원하는 폴더에 압축 해제합니다.
2. Create-Shortcut.bat을 한 번 실행해 현재 PC에 맞는 바로가기를 만듭니다.
3. 생성된 CodeFeel AI Office.lnk를 더블클릭합니다.

바로가기는 javaw.exe를 직접 실행하므로 앱의 콘솔 창을 띄우지 않습니다.
바로가기 생성 과정에서만 명령 프롬프트가 표시됩니다.
동봉된 .lnk에는 제작 PC의 경로가 들어 있을 수 있습니다.
다른 PC에서는 기존 .lnk를 먼저 누르지 말고 Create-Shortcut.bat부터 실행하세요.
기존 .lnk는 현재 PC의 경로로 덮어씁니다. 관리자 권한은 필요하지 않습니다.
배포 폴더를 이동하거나 Java 설치 경로가 바뀌면 같은 작업을 다시 하세요.
GitHub에서 받는 경우 저장소의 Code > Download ZIP으로 최신 파일을 받으세요.
기존 v1.0.1 Release ZIP에는 바로가기 생성 파일이 없습니다.

필요 환경
- Windows x64, Java 17 이상(x64)
- ChatGPT: 별도로 설치한 공식 Codex CLI
- Gemini: 별도로 설치한 공용 Antigravity CLI(agy.exe)
- 로그인 및 사용량 조회를 위한 인터넷 연결

공용 Antigravity CLI 탐색 순서
1. CODEFEEL_ANTIGRAVITY_PATH로 지정한 실행 파일
2. %LOCALAPPDATA%\agy\bin\agy.exe
3. PATH 및 사용자 홈의 .local\bin

기존 인증이 유효하면 앱 시작 시 계정 연결과 사용량 조회를 진행합니다.
추가 인증이 필요하면 브라우저에서 로그인을 완료하세요.

JavaFX와 Gson은 lib에 포함되어 있습니다.
Java, Codex CLI, Antigravity CLI 자체는 배포본에 동봉하지 않습니다.
소스, Git 정보, 개발 설정, 개인 인증 정보도 포함하지 않습니다.

Java 자동 탐색
- JAVA_HOME, PATH, Program Files의 일반적인 Java 설치 폴더를 확인합니다.
- Java 버전과 x64 여부를 확인한 뒤 해당 설치의 javaw.exe를 사용합니다.
- 찾지 못하면 Java 17 이상(x64)을 설치한 뒤 Create-Shortcut.bat을 다시 실행하세요.
- 특수한 경로라면 배포 폴더의 PowerShell에서 아래처럼 지정할 수 있습니다.
  powershell -NoProfile -ExecutionPolicy Bypass -File .\Create-Shortcut.ps1 -JavaHome "C:\Java\jdk-17"

배포용 컴파일·패키징만 수행했습니다.
앱 실행과 자동 테스트는 하지 않았으며 휴먼 테스트 대상입니다.
