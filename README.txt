CodeFeel AI Office - Windows x64 경량 배포판

Java 런타임은 포함하지 않습니다. BAT·CMD·실행 설정 스크립트도 없습니다.
앱 JAR, JavaFX·Gson 라이브러리, javaw.exe 직접 실행 바로가기를 포함합니다.

다른 PC에서 실행하는 조건
1. Windows 10/11 x64에 Java 17 이상(x64)을 별도로 설치합니다.
2. JAVA_HOME 환경 변수를 해당 PC의 Java 설치 폴더로 설정합니다.
   예: C:\Program Files\Eclipse Adoptium\jdk-17...
   JAVA_HOME에는 bin이나 javaw.exe를 붙이지 않습니다.
   JAVA_HOME\bin\javaw.exe가 존재해야 합니다.
   환경 변수를 바꾼 뒤에는 로그아웃·로그인하여 탐색기에 적용하세요.
3. 배포 폴더 전체를 C:\02.Java\AI-Office_Release에 둡니다.
4. CodeFeel AI Office.lnk를 실행합니다.

바로가기의 실행 대상은 %JAVA_HOME%\bin\javaw.exe입니다.
Java 설치 경로가 PC마다 달라도 JAVA_HOME이 맞으면 사용할 수 있습니다.
JAR·라이브러리 경로는 바로가기의 '시작 위치'를 기준으로 한 상대경로입니다.
다른 폴더에 배치할 경우 바로가기 우클릭 > 속성 > 시작 위치를
실제 배포 폴더로 바꾸세요. 아무 위치로 옮겨도 자동 동작하는 구성은 아닙니다.
ZIP 전체를 압축 해제하고 앱 JAR와 lib 폴더를 함께 유지하세요.

계정 연결
- ChatGPT: 해당 PC에 공식 Codex CLI 설치 및 ChatGPT 계정 인증
- Gemini: 해당 PC에 공용 Antigravity CLI(agy.exe) 설치 및 Google 계정 인증
- 로그인·사용량 조회에는 인터넷 연결이 필요합니다.
- 개인 로그인 정보와 CLI 실행 파일은 동봉하지 않습니다.

컴파일·패키징·파일 구조 확인만 수행했습니다.
AI는 앱 실행·로그인·전원 명령·자동 기능 테스트를 수행하지 않았습니다.
사용자가 직접 앱 실행과 연결·사용량 조회를 확인하세요.
