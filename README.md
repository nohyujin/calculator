# SciCalc Pro - 공학용 전자계산기

[![Deploy to GitHub Pages](https://github.com/nohyujin/calculator/actions/workflows/deploy.yml/badge.svg)](https://github.com/nohyujin/calculator/actions/workflows/deploy.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

> **현대적인 웹 기반 공학용 계산기** - TDD와 SOLID 원칙을 준수한 고품질 프론트엔드 프로젝트

**🔗 Live Demo**: [https://nohyujin.github.io/calculator/](https://nohyujin.github.io/calculator/)

---

## 📌 프로젝트 개요

SciCalc Pro는 웹 브라우저에서 동작하는 고급 공학용 계산기입니다. 단순한 계산기 구현을 넘어, **소프트웨어 공학의 모범 사례**를 적용하여 확장 가능하고 유지보수가 쉬운 아키텍처로 설계되었습니다.

### 🎯 프로젝트 목표

- ✅ **TDD (Test-Driven Development)** 방법론 적용
- ✅ **SOLID 원칙** 준수를 통한 객체지향 설계
- ✅ **Clean Architecture** 구현 (코어 로직과 UI 분리)
- ✅ **90% 이상의 테스트 커버리지** 달성
- ✅ **CI/CD 파이프라인** 구축 (GitHub Actions)

---

## 🏆 프로젝트 우수성

### 1. 엄격한 개발 방법론 적용

#### TDD (Test-Driven Development)
```
Red → Green → Refactor 사이클 준수
```

- **코어 로직 95% 이상 테스트 커버리지**
- 모든 기능을 테스트 먼저 작성 후 구현
- Jest 프레임워크를 활용한 자동화 테스트

#### SOLID 원칙 준수

| 원칙 | 적용 사례 |
|------|-----------|
| **SRP** (단일 책임) | 각 클래스가 하나의 책임만 담당 (Calculator, Display, Parser 분리) |
| **OCP** (개방-폐쇄) | 새로운 연산 추가 시 기존 코드 수정 없이 확장 가능 |
| **LSP** (리스코프 치환) | 모든 수학 함수가 동일한 인터페이스 구현 |
| **ISP** (인터페이스 분리) | 기본 연산, 과학 함수, 통계 함수를 별도 인터페이스로 분리 |
| **DIP** (의존성 역전) | 의존성 주입 패턴 사용, 추상화에 의존 |

### 2. 체계적인 프로젝트 관리

- **📋 상세한 문서화**: PRD, Tech Spec, Implementation Plan
- **🎫 이슈 기반 개발**: 11개 Phase로 세분화된 GitHub Issues
- **🔄 CI/CD 자동화**: GitHub Actions를 통한 자동 배포
- **📊 진행 상황 추적**: Task.md를 통한 체크리스트 관리

### 3. 현대적인 기술 스택

```javascript
Frontend: Vanilla JavaScript (ES6+)
Styling: Tailwind CSS
Testing: Jest
CI/CD: GitHub Actions
Hosting: GitHub Pages
```

**프레임워크 없이 순수 JavaScript 사용 이유:**
- 기본기 강화 및 깊은 이해
- 의존성 최소화
- 빠른 로딩 속도

---

## 🏗️ 아키텍처

### 전체 시스템 아키텍처

```mermaid
graph TB
    subgraph "Presentation Layer"
        UI[UI Controller]
        Display[Display]
        Keyboard[Keyboard Handler]
    end
    
    subgraph "Business Logic Layer"
        Calculator[Calculator]
        State[Calculator State]
        Parser[Expression Parser]
    end
    
    subgraph "Domain Layer"
        Operations[Operations Registry]
        MathFunctions[Math Functions]
        Validators[Validators]
    end
    
    UI --> Calculator
    Keyboard --> UI
    Display --> State
    Calculator --> State
    Calculator --> Parser
    Calculator --> Operations
    Calculator --> MathFunctions
    Parser --> Operations
    Parser --> MathFunctions
    
    style Calculator fill:#137fec,stroke:#fff,color:#fff
    style UI fill:#283039,stroke:#fff,color:#fff
    style State fill:#3d4957,stroke:#fff,color:#fff
```

### 클린 아키텍처 적용

```mermaid
graph LR
    subgraph "External"
        DOM[DOM/Browser]
        User[User Input]
    end
    
    subgraph "Interface Adapters"
        UIController[UI Controller]
        KeyboardHandler[Keyboard Handler]
        DisplayAdapter[Display Adapter]
    end
    
    subgraph "Application Business Rules"
        Calculator[Calculator]
        State[State Manager]
    end
    
    subgraph "Enterprise Business Rules"
        Operations[Operations]
        MathFunctions[Math Functions]
        Parser[Expression Parser]
    end
    
    User --> KeyboardHandler
    DOM --> UIController
    KeyboardHandler --> Calculator
    UIController --> Calculator
    Calculator --> DisplayAdapter
    DisplayAdapter --> DOM
    
    Calculator --> State
    Calculator --> Operations
    Calculator --> MathFunctions
    Calculator --> Parser
    
    style Calculator fill:#137fec,stroke:#fff,color:#fff
    style Operations fill:#3d4957,stroke:#fff,color:#fff
    style MathFunctions fill:#3d4957,stroke:#fff,color:#fff
```

### 데이터 흐름

```mermaid
sequenceDiagram
    participant User
    participant UI
    participant Calculator
    participant Parser
    participant Operations
    participant Display
    
    User->>UI: 버튼 클릭/키보드 입력
    UI->>Calculator: 입력 전달
    Calculator->>Parser: 수식 파싱 요청
    Parser->>Parser: 토큰화
    Parser->>Parser: 중위→후위 변환
    Parser->>Operations: 연산 실행
    Operations-->>Parser: 결과 반환
    Parser-->>Calculator: 최종 결과
    Calculator->>Display: 결과 업데이트
    Display->>User: 화면 표시
```

### 모듈 구조

```
calculator/
├── js/
│   ├── core/                    # 비즈니스 로직 (TDD 적용)
│   │   ├── calculator.js        # 메인 계산기 클래스
│   │   ├── operations.js        # 연산 클래스들 (OCP 적용)
│   │   ├── math-functions.js    # 수학 함수들 (LSP 적용)
│   │   ├── expression-parser.js # 수식 파서 (Shunting Yard)
│   │   └── calculator-state.js  # 상태 관리 (Observer 패턴)
│   ├── ui/                      # 프레젠테이션 로직
│   │   ├── display.js           # 디스플레이 어댑터 (DIP 적용)
│   │   ├── keyboard-handler.js  # 키보드 입력 처리
│   │   └── ui-controller.js     # UI 컨트롤러
│   ├── utils/                   # 유틸리티
│   │   ├── constants.js         # 상수 정의
│   │   └── validators.js        # 입력 검증
│   └── main.js                  # 의존성 주입 및 초기화
└── tests/                       # 테스트 코드
    └── core/                    # 코어 로직 테스트 (90%+ 커버리지)
```

---

## ✨ 주요 기능

### 기본 연산
- ➕ 덧셈, ➖ 뺄셈, ✖️ 곱셈, ➗ 나눗셈
- 📊 퍼센트 계산
- 🔢 소수점 연산

### 공학용 함수
- 📐 삼각함수: sin, cos, tan (DEG/RAD 모드 지원)
- 📈 로그함수: ln (자연로그), lg (상용로그)
- 🔺 지수함수: x^y, √x
- 🎲 기타: 팩토리얼(x!), 역수(1/x)
- 🔢 상수: π, e

### 고급 기능
- 🧮 복잡한 수식 계산 (예: `sin(30) + 0.5 × 124.5`)
- ⌨️ 키보드 입력 지원
- 📜 계산 히스토리 표시
- 🌙 다크 모드 UI

---

## 🛠️ 기술적 하이라이트

### 1. Shunting Yard 알고리즘 구현

수식 파싱을 위해 **Shunting Yard 알고리즘**을 직접 구현했습니다.

```javascript
// 중위 표기법 → 후위 표기법 변환
infixToPostfix(tokens) {
    const output = [];
    const operators = [];
    const precedence = { '+': 1, '-': 1, '×': 2, '÷': 2, '^': 3 };
    
    // 알고리즘 구현...
    return output;
}
```

**장점:**
- 연산자 우선순위 자동 처리
- 괄호 지원
- 확장 가능한 구조

### 2. Observer 패턴을 통한 상태 관리

```javascript
class CalculatorState {
    constructor() {
        this.observers = [];
        this.state = { /* ... */ };
    }
    
    subscribe(observer) {
        this.observers.push(observer);
    }
    
    setState(newState) {
        this.state = { ...this.state, ...newState };
        this.notify(); // 모든 observer에게 알림
    }
}
```

**장점:**
- UI와 비즈니스 로직 분리
- 느슨한 결합
- 테스트 용이성

### 3. 의존성 주입 (Dependency Injection)

```javascript
// main.js
const calculator = new Calculator(
    new OperationRegistry(),
    new MathFunctionRegistry(),
    new ExpressionParser()
);

const uiController = new UIController(
    calculator,
    new DOMDisplay(displayElement)
);
```

**장점:**
- 테스트 시 Mock 객체 주입 가능
- 컴포넌트 재사용성 향상
- SOLID의 DIP 원칙 준수

---

## 📊 테스트 전략

### 테스트 커버리지

```
코어 로직: 95%+ 커버리지
전체: 90%+ 커버리지
```

### 테스트 구조

```javascript
describe('Calculator', () => {
    describe('add', () => {
        it('should return 4 when adding 2 and 2', () => {
            // Arrange
            const calculator = new Calculator();
            
            // Act
            const result = calculator.add(2, 2);
            
            // Assert
            expect(result).toBe(4);
        });
    });
});
```

**AAA 패턴 (Arrange-Act-Assert) 적용**

---

## 🚀 시작하기

### 설치 및 실행

```bash
# 저장소 클론
git clone https://github.com/nohyujin/calculator.git
cd calculator

# 의존성 설치
npm install

# 테스트 실행
npm test

# 테스트 커버리지 확인
npm run test:coverage

# 로컬 서버 실행
npx serve .
```

### 개발 환경

- Node.js 20+
- npm 10+
- 모던 브라우저 (Chrome, Firefox, Safari, Edge)

---

## 📈 개발 프로세스

### 1. 계획 단계
- 📋 PRD (Product Requirements Document) 작성
- 🔧 Tech Spec (Technical Specification) 작성
- 📝 Implementation Plan 수립

### 2. 개발 단계
- 🔴 **RED**: 실패하는 테스트 작성
- 🟢 **GREEN**: 테스트를 통과하는 최소 코드 작성
- 🔵 **REFACTOR**: SOLID 원칙에 따라 리팩토링

### 3. 배포 단계
- ✅ 테스트 커버리지 확인
- 🔍 코드 리뷰
- 🚀 GitHub Actions를 통한 자동 배포

---

## 📚 문서

- [📋 PRD (Product Requirements Document)](docs/PRD.md)
- [🔧 Tech Spec (Technical Specification)](docs/TechSpec.md)
- [📝 Implementation Plan](docs/implementation-plan.md)
- [🧪 TDD Rules](docs/rules-tdd.md)
- [🏗️ SOLID Principles](docs/rules-solid.md)

---

## 🎯 학습 성과

이 프로젝트를 통해 다음을 학습하고 적용했습니다:

### 소프트웨어 공학
- ✅ TDD (Test-Driven Development) 방법론
- ✅ SOLID 원칙 실전 적용
- ✅ Clean Architecture 설계
- ✅ 디자인 패턴 (Observer, Strategy, Factory)

### 기술 스킬
- ✅ Vanilla JavaScript 심화
- ✅ Jest를 활용한 단위 테스트
- ✅ GitHub Actions CI/CD 구축
- ✅ 알고리즘 구현 (Shunting Yard)

### 프로젝트 관리
- ✅ 이슈 기반 개발
- ✅ 문서화 (PRD, Tech Spec)
- ✅ 버전 관리 (Git)
- ✅ 체계적인 작업 분할

---

## 🔮 향후 계획

### Phase 2 (예정)
- [ ] PWA (Progressive Web App) 지원
- [ ] 계산 히스토리 저장 기능
- [ ] 메모리 기능 (M+, M-, MR, MC)
- [ ] 라이트 모드 테마

### Phase 3 (예정)
- [ ] 그래프 그리기 기능
- [ ] 단위 변환기
- [ ] 프로그래머 모드 (2진수, 16진수)
- [ ] 통계 계산 기능

---

## 📄 라이선스

MIT License - 자유롭게 사용, 수정, 배포 가능합니다.

---

## 👨‍💻 개발자

**노유진** (Noh Yujin)

- GitHub: [@nohyujin](https://github.com/nohyujin)
- Email: your.email@example.com

---

## 🙏 감사의 말

이 프로젝트는 단순한 계산기 구현을 넘어, **소프트웨어 공학의 모범 사례를 학습하고 적용**하는 것을 목표로 했습니다. TDD, SOLID 원칙, Clean Architecture 등을 실제 프로젝트에 적용하며 많은 것을 배웠습니다.

**채용 담당자님께**: 이 프로젝트는 제가 **체계적인 개발 프로세스**와 **고품질 코드 작성**에 얼마나 진지하게 임하는지를 보여줍니다. 코드의 양보다는 **질**에 집중했으며, 유지보수 가능하고 확장 가능한 소프트웨어를 만들기 위해 노력했습니다.

---

<div align="center">

**⭐ 이 프로젝트가 마음에 드셨다면 Star를 눌러주세요! ⭐**

Made with ❤️ and ☕

</div>
