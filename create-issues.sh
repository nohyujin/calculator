#!/bin/bash

# Phase 1: 환경 설정
gh issue create --title "Phase 1: 환경 설정 및 프로젝트 구조" \
  --label "setup,phase-1" \
  --body "## 작업 배경
프로젝트 개발을 시작하기 위한 기본 환경 설정이 필요합니다. Node.js 프로젝트 초기화, Jest 테스트 프레임워크 설정, 그리고 코어 로직과 UI를 분리한 폴더 구조를 생성해야 합니다.

## 작업 내용
- [ ] Node.js 프로젝트 초기화 (\`npm init -y\`)
- [ ] Jest 설치 및 설정
  - \`npm install --save-dev jest @types/jest\`
  - package.json에 test 스크립트 추가
  - Jest 설정 (커버리지 threshold 90%)
- [ ] package.json 스크립트 설정
  - \`test\`: 테스트 실행
  - \`test:watch\`: Watch 모드
  - \`test:coverage\`: 커버리지 리포트
- [ ] .gitignore 설정 (node_modules/, coverage/)
- [ ] 폴더 구조 생성
  - \`js/core/\`: 코어 로직 (TDD 적용)
  - \`js/ui/\`: UI 로직
  - \`js/utils/\`: 유틸리티
  - \`tests/core/\`: 코어 로직 테스트
  - \`tests/utils/\`: 유틸리티 테스트
  - \`css/\`: 스타일시트

## 인수 조건
- [ ] \`npm test\` 명령어가 정상 작동
- [ ] Jest 설정에서 UI 파일(\`js/ui/**/*.js\`)이 커버리지에서 제외됨
- [ ] 모든 폴더가 생성되고 기본 파일(빈 파일)이 존재
- [ ] .gitignore가 올바르게 설정됨

## 참고 문서
- [Implementation Plan](docs/implementation-plan.md#phase-1-환경-설정-및-기본-구조-day-1)
- [TDD Rules](docs/rules-tdd.md)"

# Phase 2: 기본 연산
gh issue create --title "Phase 2: 기본 연산 구현 (TDD)" \
  --label "core,tdd,phase-2" \
  --body "## 작업 배경
계산기의 핵심 기능인 기본 산술 연산(덧셈, 뺄셈, 곱셈, 나눗셈, 퍼센트)을 TDD 방식으로 구현합니다. SOLID 원칙 중 OCP(개방-폐쇄 원칙)를 적용하여 새로운 연산을 쉽게 추가할 수 있도록 설계합니다.

## 작업 내용

### 테스트 작성 (RED)
- [ ] \`tests/core/operations.test.js\` 작성
  - [ ] AddOperation 테스트 (정상, 경계값, 에러)
  - [ ] SubtractOperation 테스트
  - [ ] MultiplyOperation 테스트
  - [ ] DivideOperation 테스트 (0으로 나누기 에러 포함)
  - [ ] PercentOperation 테스트

### 구현 (GREEN)
- [ ] \`js/core/operations.js\` 구현
  - [ ] Operation 추상 클래스
  - [ ] AddOperation, SubtractOperation, MultiplyOperation 클래스
  - [ ] DivideOperation 클래스 (0으로 나누기 에러 처리)
  - [ ] PercentOperation 클래스
  - [ ] OperationRegistry 클래스 (연산 등록 및 실행)

### 리팩토링 (REFACTOR)
- [ ] SOLID 원칙 검토
  - [ ] SRP: 각 연산이 단일 책임을 가지는가?
  - [ ] OCP: 새 연산 추가 시 기존 코드 수정 없이 확장 가능한가?
- [ ] 코드 중복 제거
- [ ] 테스트 통과 확인

## 인수 조건
- [ ] 모든 테스트가 통과함
- [ ] 테스트 커버리지 95% 이상
- [ ] 0으로 나누기 시 적절한 에러 발생
- [ ] 새로운 연산을 추가할 때 기존 코드 수정 불필요 (OCP 준수)
- [ ] 각 연산 클래스가 단일 책임만 가짐 (SRP 준수)

## 참고 문서
- [Implementation Plan](docs/implementation-plan.md#phase-2-코어-로직-구현---기본-연산-day-2)
- [SOLID Principles](docs/rules-solid.md)
- [TDD Rules](docs/rules-tdd.md)"

# Phase 3: 수학 함수
gh issue create --title "Phase 3: 수학 함수 구현 (TDD)" \
  --label "core,tdd,phase-3" \
  --body "## 작업 배경
공학용 계산기의 핵심 기능인 삼각함수, 로그함수, 지수함수 등을 TDD 방식으로 구현합니다. 각도 모드(DEG/RAD) 전환을 지원하고, LSP(리스코프 치환 원칙)를 준수하여 모든 수학 함수가 동일한 인터페이스를 따르도록 설계합니다.

## 작업 내용

### 삼각함수
- [ ] \`tests/core/math-functions.test.js\` 작성
  - [ ] SinFunction 테스트 (DEG/RAD 모드)
  - [ ] CosFunction 테스트
  - [ ] TanFunction 테스트
  - [ ] 경계값 테스트 (0, 30, 45, 60, 90도)
  - [ ] 부동소수점 정밀도 테스트
- [ ] \`js/core/math-functions.js\` 구현
  - [ ] MathFunction 추상 클래스
  - [ ] SinFunction, CosFunction, TanFunction 클래스
  - [ ] 각도 변환 유틸리티 (DEG ↔ RAD)

### 로그/지수 함수
- [ ] 테스트 작성
  - [ ] LnFunction (자연로그) 테스트
  - [ ] LgFunction (상용로그) 테스트
  - [ ] PowFunction (거듭제곱) 테스트
  - [ ] SqrtFunction (제곱근) 테스트
  - [ ] 음수 입력 에러 테스트
- [ ] 구현
  - [ ] LnFunction, LgFunction, PowFunction, SqrtFunction 클래스

### 기타 함수
- [ ] FactorialFunction 테스트 및 구현
- [ ] ReciprocalFunction (역수) 테스트 및 구현
- [ ] Constants 객체 (π, e)

## 인수 조건
- [ ] 모든 테스트가 통과함
- [ ] 테스트 커버리지 95% 이상
- [ ] sin(30°) = 0.5, cos(0°) = 1 등 정확한 값 반환
- [ ] DEG/RAD 모드 전환이 정상 작동
- [ ] 음수 로그, 음수 팩토리얼 등 에러 케이스 처리
- [ ] 모든 함수가 MathFunction 인터페이스를 따름 (LSP 준수)

## 참고 문서
- [Implementation Plan](docs/implementation-plan.md#phase-3-코어-로직-구현---수학-함수-day-3)
- [SOLID Principles](docs/rules-solid.md)
- [PRD](docs/PRD.md)"

# Phase 4: 수식 파서
gh issue create --title "Phase 4: 수식 파서 구현 (TDD)" \
  --label "core,tdd,phase-4" \
  --body "## 작업 배경
사용자가 입력한 수식 문자열을 파싱하고 계산하기 위해 Tokenizer와 Shunting Yard 알고리즘을 구현합니다. 중위 표기법을 후위 표기법으로 변환하여 연산자 우선순위를 올바르게 처리합니다.

## 작업 내용

### Tokenizer
- [ ] \`tests/core/expression-parser.test.js\` 작성
  - [ ] 숫자 토큰화 테스트
  - [ ] 연산자 토큰화 테스트
  - [ ] 함수 토큰화 테스트
  - [ ] 괄호 토큰화 테스트
  - [ ] 복잡한 수식 토큰화 테스트
- [ ] \`js/core/expression-parser.js\` 구현
  - [ ] Tokenizer 클래스
  - [ ] tokenize(expression) 메서드
  - [ ] Token 타입 정의

### Shunting Yard 알고리즘
- [ ] 테스트 작성
  - [ ] 중위 → 후위 변환 테스트
  - [ ] 괄호 포함 테스트
  - [ ] 연산자 우선순위 테스트
- [ ] 구현
  - [ ] infixToPostfix(tokens) 메서드
  - [ ] 연산자 우선순위 정의

### 후위 표기법 평가기
- [ ] 테스트 작성
  - [ ] \`2 + 3 × 4\` = 14
  - [ ] \`(2 + 3) × 4\` = 20
  - [ ] \`sin(30) + 0.5 × 124.5\` = 62.75
- [ ] 구현
  - [ ] evaluatePostfix(postfix) 메서드
  - [ ] ExpressionParser 클래스 통합

## 인수 조건
- [ ] 모든 테스트가 통과함
- [ ] 테스트 커버리지 95% 이상
- [ ] 연산자 우선순위가 올바르게 처리됨 (×, ÷ > +, −)
- [ ] 괄호가 올바르게 처리됨
- [ ] 복잡한 수식 \`sin(30) + 0.5 × 124.5\`가 정확히 계산됨
- [ ] 잘못된 수식에 대해 적절한 에러 발생

## 참고 문서
- [Implementation Plan](docs/implementation-plan.md#phase-4-수식-파서-구현-day-4)
- [Shunting Yard Algorithm](https://en.wikipedia.org/wiki/Shunting_yard_algorithm)"

# Phase 5: 상태 관리
gh issue create --title "Phase 5: 상태 관리 및 Calculator 통합 (TDD)" \
  --label "core,tdd,phase-5" \
  --body "## 작업 배경
계산기의 상태(현재 값, 이전 값, 연산자, 각도 모드 등)를 관리하고, Observer 패턴을 사용하여 상태 변화를 UI에 전달합니다. 모든 코어 컴포넌트를 통합하여 완전한 Calculator 클래스를 구현합니다.

## 작업 내용

### CalculatorState
- [ ] \`tests/core/calculator-state.test.js\` 작성
  - [ ] 상태 초기화 테스트
  - [ ] 상태 업데이트 테스트
  - [ ] 각도 모드 전환 테스트
  - [ ] 히스토리 관리 테스트
  - [ ] Observer 패턴 테스트
- [ ] \`js/core/calculator-state.js\` 구현
  - [ ] CalculatorState 클래스
  - [ ] Observer 패턴 구현
  - [ ] setState(newState) 메서드
  - [ ] subscribe(observer) 메서드

### Calculator 통합
- [ ] \`tests/core/calculator.test.js\` 작성
  - [ ] 전체 계산 흐름 테스트
  - [ ] 연속 계산 테스트
  - [ ] 에러 처리 테스트
- [ ] \`js/core/calculator.js\` 구현
  - [ ] Calculator 클래스
  - [ ] 의존성 주입 (DIP 원칙)
  - [ ] 모든 컴포넌트 통합

### 커버리지 확인
- [ ] 전체 코어 로직 테스트 커버리지 90% 이상 확인

## 인수 조건
- [ ] 모든 테스트가 통과함
- [ ] 코어 로직 전체 커버리지 90% 이상
- [ ] 상태 변화 시 Observer에게 알림이 전달됨
- [ ] Calculator가 의존성 주입을 통해 구성됨 (DIP 준수)
- [ ] 연속 계산이 정상 작동 (예: 2 + 3 = 5, + 4 = 9)

## 참고 문서
- [Implementation Plan](docs/implementation-plan.md#phase-5-상태-관리-구현-day-4)
- [SOLID Principles](docs/rules-solid.md#5-dip-dependency-inversion-principle)"

# Phase 6: HTML 구조
gh issue create --title "Phase 6: HTML 구조 구현" \
  --label "frontend,html,phase-6" \
  --body "## 작업 배경
계산기의 UI를 구성하기 위한 HTML 마크업을 작성합니다. 시맨틱 HTML5 태그를 사용하고, 접근성(a11y)과 SEO를 고려하여 구현합니다.

## 작업 내용

### 기본 구조
- [ ] \`index.html\` 작성
  - [ ] DOCTYPE 및 메타 태그
  - [ ] SEO 메타 태그 (description, keywords)
  - [ ] 폰트 로드 (Google Fonts: Space Grotesk, Noto Sans)
  - [ ] Tailwind CSS CDN
  - [ ] Material Symbols 아이콘

### 계산기 레이아웃
- [ ] 헤더 영역
  - [ ] 로고 및 앱 이름 (SciCalc Pro)
  - [ ] 각도 모드 토글 버튼 (DEG/RAD)
- [ ] 디스플레이 영역
  - [ ] 히스토리 표시 영역
  - [ ] 메인 디스플레이 (큰 글씨)
  - [ ] 커서 요소
- [ ] 키패드 영역
  - [ ] 5×7 그리드 레이아웃 (35개 버튼)
  - [ ] 모든 버튼 배치 (숫자, 연산자, 함수)

### 접근성 및 SEO
- [ ] 시맨틱 HTML5 태그 사용 (\`<main>\`, \`<header>\`, \`<section>\`)
- [ ] 모든 버튼에 aria-label 추가
- [ ] 디스플레이에 role=\"textbox\", aria-live=\"polite\" 추가
- [ ] 적절한 ID 및 클래스 네이밍

## 인수 조건
- [ ] HTML이 W3C 유효성 검사 통과
- [ ] 모든 버튼이 고유한 ID를 가짐
- [ ] 접근성 검사 도구(axe, Lighthouse)에서 95점 이상
- [ ] SEO 메타 태그가 올바르게 설정됨
- [ ] 폰트와 아이콘이 정상 로드됨

## 참고 문서
- [Implementation Plan](docs/implementation-plan.md#phase-6-html-구조-구현-day-5)
- [Design Reference](design/code.html)"

# Phase 7: CSS 스타일링
gh issue create --title "Phase 7: CSS 스타일링 구현" \
  --label "frontend,css,phase-7" \
  --body "## 작업 배경
Tailwind CSS를 사용하여 계산기의 스타일을 구현합니다. 다크 모드 기반의 현대적인 디자인을 적용하고, 반응형 디자인과 애니메이션 효과를 추가합니다.

## 작업 내용

### Tailwind 설정
- [ ] Tailwind config 작성
  - [ ] 커스텀 색상 정의 (primary: #137fec)
  - [ ] 폰트 패밀리 설정
  - [ ] 다크 모드 설정

### 레이아웃 스타일
- [ ] 계산기 컨테이너 스타일 (max-width: 480px)
- [ ] 헤더 스타일
- [ ] 디스플레이 스타일 (min-height: 140px)
- [ ] 키패드 그리드 스타일 (5열, gap-3)

### 버튼 스타일
- [ ] 기본 버튼 스타일 (높이, 라운드, 폰트)
- [ ] 숫자 버튼 스타일 (#3d4957)
- [ ] 연산자 버튼 스타일 (primary 색상)
- [ ] 함수 버튼 스타일 (#283039)
- [ ] Hover/Active 효과
- [ ] = 버튼 특별 스타일 (2열 병합, shadow)

### 애니메이션
- [ ] 커서 깜빡임 애니메이션 (@keyframes blink)
- [ ] 버튼 클릭 효과 (transform: scale)
- [ ] 전환 효과 (transition-colors)

### 반응형 디자인
- [ ] 모바일 최적화 (padding, font-size)
- [ ] 터치 타겟 크기 확인 (최소 48px)

## 인수 조건
- [ ] 디자인이 참고 이미지(design/screen.png)와 일치
- [ ] 모든 버튼이 hover 시 시각적 피드백 제공
- [ ] 커서 애니메이션이 부드럽게 깜빡임
- [ ] 모바일 기기에서 터치하기 쉬움
- [ ] 다크 모드가 올바르게 적용됨

## 참고 문서
- [Implementation Plan](docs/implementation-plan.md#phase-7-css-스타일링-day-5)
- [Design Screenshot](design/screen.png)
- [PRD - 색상 시스템](docs/PRD.md#223-색상-시스템)"

# Phase 8: UI 로직
gh issue create --title "Phase 8: UI 로직 구현 (수동 테스트)" \
  --label "frontend,ui,phase-8" \
  --body "## 작업 배경
사용자 인터페이스와 코어 로직을 연결하는 UI 컨트롤러를 구현합니다. DOM 조작, 이벤트 처리, 디스플레이 업데이트를 담당합니다. **UI 로직은 자동화 테스트를 작성하지 않고 수동 테스트로만 검증합니다.**

## 작업 내용

### Display 클래스
- [ ] \`js/ui/display.js\` 구현
  - [ ] DisplayInterface 추상 클래스
  - [ ] DOMDisplay 구현
  - [ ] show(value) 메서드
  - [ ] clear() 메서드
  - [ ] showHistory(text) 메서드

### UIController
- [ ] \`js/ui/ui-controller.js\` 구현
  - [ ] UIController 클래스
  - [ ] DOM 요소 참조 (querySelector)
  - [ ] 이벤트 리스너 등록
  - [ ] 디스플레이 업데이트 로직
  - [ ] 상태 동기화 (Observer 패턴)

### 버튼 이벤트 처리
- [ ] 숫자 버튼 클릭 핸들러
- [ ] 연산자 버튼 클릭 핸들러
- [ ] 함수 버튼 클릭 핸들러
- [ ] 제어 버튼 핸들러 (AC, Backspace, =)
- [ ] 각도 모드 토글 핸들러

## 인수 조건 (수동 테스트)
- [ ] 모든 버튼 클릭 시 정상 동작
- [ ] 디스플레이가 즉시 업데이트됨
- [ ] 각도 모드 토글이 시각적으로 표시됨
- [ ] AC 버튼으로 초기화 가능
- [ ] Backspace로 마지막 입력 삭제 가능
- [ ] = 버튼으로 계산 결과 표시

## 참고 문서
- [Implementation Plan](docs/implementation-plan.md#phase-8-ui-로직-구현-day-6)
- [TDD Rules - UI 제외](docs/rules-tdd.md#적용-범위)"

# Phase 9: 키보드 및 통합
gh issue create --title "Phase 9: 키보드 입력 및 앱 통합" \
  --label "frontend,integration,phase-9" \
  --body "## 작업 배경
키보드 입력을 지원하고, 모든 컴포넌트를 통합하여 완전한 계산기 애플리케이션을 완성합니다. 의존성 주입을 사용하여 컴포넌트 간 결합도를 낮춥니다.

## 작업 내용

### KeyboardHandler
- [ ] \`js/ui/keyboard-handler.js\` 구현
  - [ ] KeyboardHandler 클래스
  - [ ] 키 매핑 정의 (0-9, +, -, *, /, Enter, Escape, Backspace)
  - [ ] keydown 이벤트 리스너
  - [ ] 키보드 단축키 지원

### 앱 통합
- [ ] \`js/main.js\` 구현
  - [ ] 모든 컴포넌트 인스턴스 생성
  - [ ] 의존성 주입 설정
  - [ ] DOM 로드 후 초기화
  - [ ] 기본 연산 및 함수 등록
  - [ ] 이벤트 리스너 등록

### 에러 처리
- [ ] 전역 에러 핸들러
- [ ] 사용자 친화적 에러 메시지
- [ ] 콘솔 에러 로깅

## 인수 조건 (수동 테스트)
- [ ] 숫자 키(0-9) 입력 시 디스플레이에 표시
- [ ] 연산자 키(+, -, *, /) 입력 시 정상 동작
- [ ] Enter 키로 계산 실행
- [ ] Escape 키로 초기화
- [ ] Backspace 키로 마지막 문자 삭제
- [ ] 에러 발생 시 \"Error\" 메시지 표시
- [ ] 콘솔에 에러 없음

## 참고 문서
- [Implementation Plan](docs/implementation-plan.md#phase-9-통합-및-메인-앱-day-6)
- [SOLID Principles - DIP](docs/rules-solid.md#5-dip-dependency-inversion-principle)"

# Phase 10: 테스트 및 검증
gh issue create --title "Phase 10: 테스트 및 검증" \
  --label "testing,qa,phase-10" \
  --body "## 작업 배경
모든 기능이 정상 작동하는지 확인하고, 브라우저 호환성과 성능을 검증합니다. 코어 로직은 자동화 테스트로, UI는 수동 테스트로 검증합니다.

## 작업 내용

### 자동화 테스트
- [ ] 모든 단위 테스트 실행 (\`npm test\`)
- [ ] 커버리지 확인 (\`npm run test:coverage\`)
- [ ] 코어 로직 커버리지 90% 이상 확인
- [ ] 통합 테스트 (전체 계산 흐름)

### 수동 UI 테스트
- [ ] 모든 버튼 동작 확인
- [ ] 키보드 입력 확인
- [ ] 각도 모드 전환 확인
- [ ] 에러 메시지 표시 확인
- [ ] 디스플레이 업데이트 확인
- [ ] 애니메이션 부드러움 확인

### 브라우저 호환성
- [ ] Chrome (최신) 테스트
- [ ] Firefox (최신) 테스트
- [ ] Safari (최신) 테스트
- [ ] Edge (최신) 테스트
- [ ] Mobile Safari (iOS 14+) 테스트
- [ ] Chrome Mobile (Android 10+) 테스트

### 성능 측정
- [ ] Lighthouse 점수 측정
  - [ ] Performance: 90+ 목표
  - [ ] Accessibility: 95+ 목표
  - [ ] Best Practices: 95+ 목표
  - [ ] SEO: 100 목표
- [ ] 로딩 시간 측정 (2초 이내)
- [ ] 계산 응답 시간 측정 (100ms 이내)

### 버그 수정
- [ ] 발견된 버그 목록 작성
- [ ] 우선순위 지정
- [ ] 버그 수정
- [ ] 회귀 테스트

## 인수 조건
- [ ] 코어 로직 테스트 커버리지 90% 이상
- [ ] 모든 브라우저에서 정상 작동
- [ ] Lighthouse 점수 목표 달성
- [ ] 알려진 버그 없음
- [ ] 모든 수동 테스트 항목 통과

## 참고 문서
- [Implementation Plan](docs/implementation-plan.md#phase-10-테스트-및-검증-day-7)
- [TDD Rules](docs/rules-tdd.md)"

# Phase 11: 배포
gh issue create --title "Phase 11: 문서화 및 배포" \
  --label "deployment,documentation,phase-11" \
  --body "## 작업 배경
프로젝트를 완료하고 GitHub Pages에 배포합니다. 코드 문서화를 완료하고, 사용자 가이드를 작성합니다.

## 작업 내용

### 코드 문서화
- [ ] JSDoc 주석 추가 (모든 public 메서드)
- [ ] 복잡한 로직에 설명 주석 추가
- [ ] README.md 업데이트
  - [ ] 프로젝트 설명
  - [ ] 설치 및 실행 방법
  - [ ] 기능 목록
  - [ ] 기술 스택
  - [ ] 라이선스

### 사용자 문서
- [ ] 사용 가이드 작성
- [ ] 키보드 단축키 목록
- [ ] FAQ 작성

### 배포 준비
- [ ] .gitignore 확인
- [ ] package.json 정리
- [ ] 불필요한 파일 제거
- [ ] 최종 커밋

### GitHub Pages 배포
- [ ] GitHub 저장소 푸시
- [ ] GitHub Actions 워크플로우 확인
- [ ] 배포 성공 확인
- [ ] 실제 URL에서 동작 확인 (https://nohyujin.github.io/calculator/)

## 인수 조건
- [ ] 모든 public 메서드에 JSDoc 주석 존재
- [ ] README.md가 프로젝트를 명확히 설명
- [ ] GitHub Pages에 성공적으로 배포됨
- [ ] 배포된 URL에서 모든 기능 정상 작동
- [ ] GitHub Actions 워크플로우가 성공적으로 실행됨

## 참고 문서
- [Implementation Plan](docs/implementation-plan.md#phase-11-문서화-및-배포-준비-day-7)
- [GitHub Actions Workflow](.github/workflows/deploy.yml)"

echo "모든 GitHub 이슈가 생성되었습니다!"
