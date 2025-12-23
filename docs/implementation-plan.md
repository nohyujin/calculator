# Implementation Plan
# SciCalc Pro 구현 계획

**문서 버전**: 1.0  
**작성일**: 2025-12-23  
**예상 기간**: 6-7일

---

## 개요

이 문서는 SciCalc Pro 계산기의 구현 계획을 단계별로 세분화하여 정리한 문서입니다. TDD와 SOLID 원칙을 준수하며 진행합니다.

---

## Phase 1: 환경 설정 및 기본 구조 (Day 1)

### 1.1 개발 환경 설정
- [ ] Node.js 프로젝트 초기화
  ```bash
  npm init -y
  ```
- [ ] Jest 설치 및 설정
  ```bash
  npm install --save-dev jest @types/jest
  ```
- [ ] package.json 스크립트 설정
  - `test`: 테스트 실행
  - `test:watch`: Watch 모드
  - `test:coverage`: 커버리지 리포트
- [ ] .gitignore 설정
  - node_modules/
  - coverage/
  - .DS_Store

### 1.2 프로젝트 폴더 구조 생성
```
calculator/
├── js/
│   ├── core/                   # 코어 로직 (TDD 적용)
│   │   ├── calculator.js
│   │   ├── operations.js
│   │   ├── math-functions.js
│   │   ├── expression-parser.js
│   │   └── calculator-state.js
│   ├── ui/                     # UI 로직
│   │   ├── display.js
│   │   ├── keyboard-handler.js
│   │   └── ui-controller.js
│   ├── utils/
│   │   ├── constants.js
│   │   └── validators.js
│   └── main.js
├── tests/
│   ├── core/
│   │   ├── calculator.test.js
│   │   ├── operations.test.js
│   │   ├── math-functions.test.js
│   │   ├── expression-parser.test.js
│   │   └── calculator-state.test.js
│   └── utils/
│       └── validators.test.js
├── css/
│   └── styles.css
└── index.html
```

- [ ] 폴더 구조 생성
- [ ] 기본 파일 생성 (빈 파일)

---

## Phase 2: 코어 로직 구현 - 기본 연산 (Day 2)

> **TDD 적용**: 모든 코어 로직은 테스트 먼저 작성

### 2.1 기본 연산 클래스 (BasicCalculator)

#### 2.1.1 테스트 작성 (RED)
- [ ] `tests/core/operations.test.js` 작성
  - [ ] 덧셈 테스트
  - [ ] 뺄셈 테스트
  - [ ] 곱셈 테스트
  - [ ] 나눗셈 테스트
  - [ ] 0으로 나누기 에러 테스트
  - [ ] 퍼센트 계산 테스트

#### 2.1.2 구현 (GREEN)
- [ ] `js/core/operations.js` 구현
  - [ ] Operation 추상 클래스
  - [ ] AddOperation 클래스
  - [ ] SubtractOperation 클래스
  - [ ] MultiplyOperation 클래스
  - [ ] DivideOperation 클래스
  - [ ] PercentOperation 클래스

#### 2.1.3 리팩토링 (REFACTOR)
- [ ] SOLID 원칙 검토
  - [ ] SRP: 각 연산이 단일 책임을 가지는가?
  - [ ] OCP: 새 연산 추가 시 확장 가능한가?
- [ ] 코드 중복 제거
- [ ] 테스트 통과 확인

### 2.2 연산 레지스트리 (OperationRegistry)

#### 2.2.1 테스트 작성
- [ ] `tests/core/operations.test.js`에 추가
  - [ ] 연산 등록 테스트
  - [ ] 연산 실행 테스트
  - [ ] 미등록 연산 에러 테스트

#### 2.2.2 구현
- [ ] `js/core/operations.js`에 OperationRegistry 추가
  - [ ] register(symbol, operation) 메서드
  - [ ] execute(symbol, a, b) 메서드

#### 2.2.3 리팩토링
- [ ] OCP 원칙 확인
- [ ] 테스트 통과 확인

---

## Phase 3: 코어 로직 구현 - 수학 함수 (Day 3)

### 3.1 삼각함수 클래스

#### 3.1.1 테스트 작성
- [ ] `tests/core/math-functions.test.js` 작성
  - [ ] sin 함수 테스트 (DEG/RAD)
  - [ ] cos 함수 테스트 (DEG/RAD)
  - [ ] tan 함수 테스트 (DEG/RAD)
  - [ ] 경계값 테스트 (0, 30, 45, 60, 90도)
  - [ ] 부동소수점 정밀도 테스트

#### 3.1.2 구현
- [ ] `js/core/math-functions.js` 구현
  - [ ] MathFunction 추상 클래스
  - [ ] SinFunction 클래스
  - [ ] CosFunction 클래스
  - [ ] TanFunction 클래스
  - [ ] 각도 변환 유틸리티

#### 3.1.3 리팩토링
- [ ] LSP 원칙 확인
- [ ] 테스트 통과 확인

### 3.2 로그 및 지수 함수

#### 3.2.1 테스트 작성
- [ ] `tests/core/math-functions.test.js`에 추가
  - [ ] ln (자연로그) 테스트
  - [ ] lg (상용로그) 테스트
  - [ ] pow (거듭제곱) 테스트
  - [ ] sqrt (제곱근) 테스트
  - [ ] 음수 입력 에러 테스트

#### 3.2.2 구현
- [ ] `js/core/math-functions.js`에 추가
  - [ ] LnFunction 클래스
  - [ ] LgFunction 클래스
  - [ ] PowFunction 클래스
  - [ ] SqrtFunction 클래스

#### 3.2.3 리팩토링
- [ ] 코드 중복 제거
- [ ] 테스트 통과 확인

### 3.3 기타 수학 함수

#### 3.3.1 테스트 작성
- [ ] 팩토리얼 테스트
- [ ] 역수 테스트
- [ ] 상수 (π, e) 테스트

#### 3.3.2 구현
- [ ] FactorialFunction 클래스
- [ ] ReciprocalFunction 클래스
- [ ] Constants 객체

---

## Phase 4: 수식 파서 구현 (Day 4)

### 4.1 토크나이저 (Tokenizer)

#### 4.1.1 테스트 작성
- [ ] `tests/core/expression-parser.test.js` 작성
  - [ ] 숫자 토큰화 테스트
  - [ ] 연산자 토큰화 테스트
  - [ ] 함수 토큰화 테스트
  - [ ] 괄호 토큰화 테스트
  - [ ] 복잡한 수식 토큰화 테스트

#### 4.1.2 구현
- [ ] `js/core/expression-parser.js` 구현
  - [ ] Tokenizer 클래스
  - [ ] tokenize(expression) 메서드
  - [ ] Token 타입 정의

### 4.2 Shunting Yard 알고리즘

#### 4.2.1 테스트 작성
- [ ] 중위 표기법 → 후위 표기법 변환 테스트
  - [ ] 기본 연산 테스트
  - [ ] 괄호 포함 테스트
  - [ ] 연산자 우선순위 테스트

#### 4.2.2 구현
- [ ] infixToPostfix(tokens) 메서드
- [ ] 연산자 우선순위 정의

### 4.3 후위 표기법 평가기

#### 4.3.1 테스트 작성
- [ ] 후위 표기법 계산 테스트
- [ ] 복잡한 수식 계산 테스트
  - [ ] `2 + 3 × 4` = 14
  - [ ] `(2 + 3) × 4` = 20
  - [ ] `sin(30) + 0.5 × 124.5` = 62.75

#### 4.3.2 구현
- [ ] evaluatePostfix(postfix) 메서드
- [ ] ExpressionParser 클래스 통합

---

## Phase 5: 상태 관리 구현 (Day 4)

### 5.1 계산기 상태 클래스

#### 5.1.1 테스트 작성
- [ ] `tests/core/calculator-state.test.js` 작성
  - [ ] 상태 초기화 테스트
  - [ ] 상태 업데이트 테스트
  - [ ] 각도 모드 전환 테스트
  - [ ] 히스토리 관리 테스트

#### 5.1.2 구현
- [ ] `js/core/calculator-state.js` 구현
  - [ ] CalculatorState 클래스
  - [ ] Observer 패턴 구현
  - [ ] setState(newState) 메서드
  - [ ] subscribe(observer) 메서드

### 5.2 계산기 통합 클래스

#### 5.2.1 테스트 작성
- [ ] `tests/core/calculator.test.js` 작성
  - [ ] 전체 계산 흐름 테스트
  - [ ] 연속 계산 테스트
  - [ ] 에러 처리 테스트

#### 5.2.2 구현
- [ ] `js/core/calculator.js` 구현
  - [ ] Calculator 클래스
  - [ ] 의존성 주입 (DIP 원칙)
  - [ ] 모든 컴포넌트 통합

---

## Phase 6: HTML 구조 구현 (Day 5)

### 6.1 기본 HTML 구조
- [ ] `index.html` 작성
  - [ ] DOCTYPE 및 메타 태그
  - [ ] SEO 최적화
  - [ ] 폰트 로드 (Google Fonts)
  - [ ] Tailwind CSS CDN
  - [ ] Material Symbols

### 6.2 계산기 레이아웃
- [ ] 헤더 영역
  - [ ] 로고 및 앱 이름
  - [ ] 각도 모드 토글 (DEG/RAD)
- [ ] 디스플레이 영역
  - [ ] 히스토리 표시
  - [ ] 메인 디스플레이
  - [ ] 커서 애니메이션
- [ ] 키패드 영역
  - [ ] 5×7 그리드 레이아웃
  - [ ] 모든 버튼 배치
  - [ ] 접근성 속성 (aria-label, role)

### 6.3 시맨틱 마크업
- [ ] 적절한 HTML5 태그 사용
- [ ] ID 및 클래스 네이밍
- [ ] 접근성 고려

---

## Phase 7: CSS 스타일링 (Day 5)

### 7.1 Tailwind 설정
- [ ] Tailwind config 작성
  - [ ] 커스텀 색상 정의
  - [ ] 폰트 패밀리 설정
  - [ ] 다크 모드 설정

### 7.2 레이아웃 스타일
- [ ] 계산기 컨테이너 스타일
- [ ] 헤더 스타일
- [ ] 디스플레이 스타일
- [ ] 키패드 그리드 스타일

### 7.3 버튼 스타일
- [ ] 기본 버튼 스타일
- [ ] 숫자 버튼 스타일
- [ ] 연산자 버튼 스타일
- [ ] 함수 버튼 스타일
- [ ] Hover/Active 효과

### 7.4 애니메이션
- [ ] 커서 깜빡임 애니메이션
- [ ] 버튼 클릭 효과
- [ ] 전환 효과 (transition)

### 7.5 반응형 디자인
- [ ] 모바일 최적화
- [ ] 터치 타겟 크기 확인

---

## Phase 8: UI 로직 구현 (Day 6)

> **주의**: UI 로직은 TDD 제외. 자동화된 테스트를 작성하지 않고 수동 테스트로만 검증합니다.

### 8.1 Display 클래스
- [ ] `js/ui/display.js` 구현
  - [ ] DisplayInterface 추상 클래스
  - [ ] DOMDisplay 구현
  - [ ] show(value) 메서드
  - [ ] clear() 메서드
  - [ ] showHistory(text) 메서드

### 8.2 UI Controller
- [ ] `js/ui/ui-controller.js` 구현
  - [ ] UIController 클래스
  - [ ] DOM 요소 참조
  - [ ] 이벤트 리스너 등록
  - [ ] 디스플레이 업데이트
  - [ ] 상태 동기화 (Observer 패턴)

### 8.3 버튼 이벤트 처리
- [ ] 숫자 버튼 클릭 핸들러
- [ ] 연산자 버튼 클릭 핸들러
- [ ] 함수 버튼 클릭 핸들러
- [ ] 제어 버튼 핸들러 (AC, Backspace, =)
- [ ] 각도 모드 토글 핸들러

### 8.4 키보드 입력 처리
- [ ] `js/ui/keyboard-handler.js` 구현
  - [ ] KeyboardHandler 클래스
  - [ ] 키 매핑 정의
  - [ ] keydown 이벤트 리스너
  - [ ] 키보드 단축키 지원

---

## Phase 9: 통합 및 메인 앱 (Day 6)

### 9.1 의존성 주입 설정
- [ ] `js/main.js` 구현
  - [ ] 모든 컴포넌트 인스턴스 생성
  - [ ] 의존성 주입
  - [ ] 초기화 로직

### 9.2 앱 초기화
- [ ] DOM 로드 후 초기화
- [ ] 기본 연산 등록
- [ ] 수학 함수 등록
- [ ] 이벤트 리스너 등록

### 9.3 에러 처리
- [ ] 전역 에러 핸들러
- [ ] 사용자 친화적 에러 메시지
- [ ] 에러 로깅

---

## Phase 10: 테스트 및 검증 (Day 7)

### 10.1 단위 테스트 실행
- [ ] 모든 테스트 실행
  ```bash
  npm test
  ```
- [ ] 커버리지 확인
  ```bash
  npm run test:coverage
  ```
- [ ] 커버리지 90% 이상 확인

### 10.2 통합 테스트
- [ ] 전체 계산 흐름 테스트
- [ ] 복잡한 수식 계산 테스트
- [ ] 에러 케이스 테스트

### 10.3 수동 UI 테스트

> **중요**: UI 테스트는 자동화하지 않습니다. 아래 항목들을 수동으로 확인합니다.

- [ ] 모든 버튼 동작 확인
- [ ] 키보드 입력 확인
- [ ] 각도 모드 전환 확인
- [ ] 에러 메시지 확인
- [ ] 디스플레이 업데이트 확인
- [ ] 애니메이션 부드러움 확인

### 10.4 브라우저 호환성 테스트
- [ ] Chrome 테스트
- [ ] Firefox 테스트
- [ ] Safari 테스트
- [ ] Edge 테스트
- [ ] 모바일 브라우저 테스트

### 10.5 성능 테스트
- [ ] Lighthouse 점수 측정
  - [ ] Performance: 90+ 목표
  - [ ] Accessibility: 95+ 목표
  - [ ] Best Practices: 95+ 목표
  - [ ] SEO: 100 목표
- [ ] 로딩 시간 측정 (2초 이내)
- [ ] 계산 응답 시간 측정 (100ms 이내)

### 10.6 버그 수정
- [ ] 발견된 버그 목록 작성
- [ ] 우선순위 지정
- [ ] 버그 수정
- [ ] 회귀 테스트

---

## Phase 11: 문서화 및 배포 준비 (Day 7)

### 11.1 코드 문서화
- [ ] JSDoc 주석 추가
- [ ] 복잡한 로직 설명 주석
- [ ] README 업데이트

### 11.2 사용자 문서
- [ ] 사용 가이드 작성
- [ ] 키보드 단축키 목록
- [ ] FAQ 작성

### 11.3 배포 준비
- [ ] .gitignore 확인
- [ ] package.json 정리
- [ ] 불필요한 파일 제거
- [ ] 최종 커밋

### 11.4 GitHub Pages 배포
- [ ] GitHub 저장소 푸시
- [ ] GitHub Actions 워크플로우 확인
- [ ] 배포 성공 확인
- [ ] 실제 URL에서 동작 확인

---

## Phase 12: 최적화 및 개선 (선택사항)

### 12.1 성능 최적화
- [ ] 코드 압축 (Minification)
- [ ] 리소스 최적화
- [ ] 캐싱 전략

### 12.2 PWA 지원 (Phase 2)
- [ ] Service Worker 등록
- [ ] manifest.json 생성
- [ ] 오프라인 지원

### 12.3 추가 기능 (Phase 2)
- [ ] 계산 히스토리 저장
- [ ] 메모리 기능 (M+, M-, MR, MC)
- [ ] 테마 전환 (라이트 모드)

---

## 체크리스트 요약

### 필수 완료 항목 (MVP)
- [ ] 환경 설정 완료
- [ ] 기본 연산 구현 및 테스트
- [ ] 수학 함수 구현 및 테스트
- [ ] 수식 파서 구현 및 테스트
- [ ] 상태 관리 구현 및 테스트
- [ ] HTML 구조 완성
- [ ] CSS 스타일링 완성
- [ ] UI 로직 구현
- [ ] 키보드 지원
- [ ] 테스트 커버리지 90% 이상
- [ ] 브라우저 호환성 확인
- [ ] 배포 완료

### 선택 항목
- [ ] PWA 지원
- [ ] 추가 기능 구현
- [ ] 성능 최적화

---

## 일정 관리

| Day | Phase | 주요 작업 | 예상 시간 |
|-----|-------|-----------|-----------|
| 1 | Phase 1 | 환경 설정 및 구조 | 4시간 |
| 2 | Phase 2 | 기본 연산 TDD | 6시간 |
| 3 | Phase 3 | 수학 함수 TDD | 6시간 |
| 4 | Phase 4-5 | 파서 및 상태 관리 | 6시간 |
| 5 | Phase 6-7 | HTML/CSS | 6시간 |
| 6 | Phase 8-9 | UI 로직 및 통합 | 6시간 |
| 7 | Phase 10-11 | 테스트 및 배포 | 6시간 |

**총 예상 시간**: 40시간 (약 7일)

---

## 참고 자료

- [PRD](PRD.md)
- [Tech Spec](TechSpec.md)
- [TDD Rules](rules-tdd.md)
- [SOLID Principles](rules-solid.md)

---

**문서 상태**: 초안  
**다음 단계**: Phase 1 시작
