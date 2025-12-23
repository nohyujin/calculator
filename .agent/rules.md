# SciCalc Pro - 프로젝트 개발 규칙

## 1. 테스트 주도 개발 (TDD)

### 1.1 적용 범위
- **코어 로직**: TDD 필수 적용
  - 계산 엔진 (`calculator.js`)
  - 수학 함수 (`math-functions.js`)
  - 수식 파서 (`expression-parser.js`)
  - 상태 관리 (`calculator-state.js`)
  
- **UI 로직**: TDD 제외
  - DOM 조작 (`ui.js`)
  - 이벤트 핸들러 (`keyboard.js`)
  - 화면 렌더링

### 1.2 TDD 사이클 (Red-Green-Refactor)

```
1. RED: 실패하는 테스트 작성
   - 구현하려는 기능의 테스트 케이스 작성
   - 테스트 실행 → 실패 확인

2. GREEN: 테스트를 통과하는 최소한의 코드 작성
   - 테스트를 통과시키는 코드 구현
   - 테스트 실행 → 성공 확인

3. REFACTOR: 코드 개선
   - 중복 제거, 가독성 향상
   - 테스트 실행 → 여전히 성공 확인
```

### 1.3 테스트 작성 규칙

#### 테스트 파일 구조
```
tests/
├── calculator.test.js          # 계산기 핵심 로직 테스트
├── math-functions.test.js      # 수학 함수 테스트
├── expression-parser.test.js   # 수식 파서 테스트
└── calculator-state.test.js    # 상태 관리 테스트
```

#### 테스트 네이밍 컨벤션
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

#### AAA 패턴 (Arrange-Act-Assert)
- **Arrange**: 테스트 준비 (객체 생성, 초기값 설정)
- **Act**: 테스트 실행 (메서드 호출)
- **Assert**: 결과 검증 (기대값과 비교)

### 1.4 테스트 커버리지 목표
- **코어 로직**: 90% 이상
- **엣지 케이스**: 모든 경계값 테스트
- **에러 처리**: 모든 예외 상황 테스트

---

## 2. SOLID 원칙

### 2.1 Single Responsibility Principle (단일 책임 원칙)

**규칙**: 하나의 클래스는 하나의 책임만 가져야 한다.

#### ✅ Good Example
```javascript
// 계산만 담당
class Calculator {
    add(a, b) { return a + b; }
    subtract(a, b) { return a - b; }
}

// 디스플레이만 담당
class Display {
    show(value) { /* ... */ }
    clear() { /* ... */ }
}

// 히스토리만 담당
class HistoryManager {
    add(entry) { /* ... */ }
    getAll() { /* ... */ }
}
```

#### ❌ Bad Example
```javascript
// 계산, 디스플레이, 히스토리를 모두 담당 (책임 과다)
class Calculator {
    add(a, b) { return a + b; }
    showResult(value) { /* DOM 조작 */ }
    saveHistory(entry) { /* 히스토리 저장 */ }
}
```

### 2.2 Open/Closed Principle (개방-폐쇄 원칙)

**규칙**: 확장에는 열려있고, 수정에는 닫혀있어야 한다.

#### ✅ Good Example
```javascript
// 기본 연산 인터페이스
class Operation {
    execute(a, b) {
        throw new Error('Must implement execute method');
    }
}

// 새로운 연산 추가 시 기존 코드 수정 없이 확장
class AddOperation extends Operation {
    execute(a, b) { return a + b; }
}

class MultiplyOperation extends Operation {
    execute(a, b) { return a * b; }
}

class PowerOperation extends Operation {
    execute(a, b) { return Math.pow(a, b); }
}

class Calculator {
    constructor() {
        this.operations = new Map();
    }
    
    registerOperation(symbol, operation) {
        this.operations.set(symbol, operation);
    }
    
    calculate(a, symbol, b) {
        const operation = this.operations.get(symbol);
        return operation.execute(a, b);
    }
}
```

### 2.3 Liskov Substitution Principle (리스코프 치환 원칙)

**규칙**: 자식 클래스는 부모 클래스를 대체할 수 있어야 한다.

#### ✅ Good Example
```javascript
class MathFunction {
    calculate(value, angleMode) {
        throw new Error('Must implement calculate method');
    }
}

class SinFunction extends MathFunction {
    calculate(value, angleMode = 'DEG') {
        const rad = angleMode === 'DEG' ? value * Math.PI / 180 : value;
        return Math.sin(rad);
    }
}

class CosFunction extends MathFunction {
    calculate(value, angleMode = 'DEG') {
        const rad = angleMode === 'DEG' ? value * Math.PI / 180 : value;
        return Math.cos(rad);
    }
}

// 부모 타입으로 자식 객체 사용 가능
function executeMathFunction(mathFunc, value, angleMode) {
    return mathFunc.calculate(value, angleMode);
}

const sin = new SinFunction();
const cos = new CosFunction();
executeMathFunction(sin, 30, 'DEG'); // 0.5
executeMathFunction(cos, 0, 'DEG');  // 1
```

### 2.4 Interface Segregation Principle (인터페이스 분리 원칙)

**규칙**: 클라이언트는 사용하지 않는 인터페이스에 의존하지 않아야 한다.

#### ✅ Good Example
```javascript
// 작은 인터페이스로 분리
class BasicCalculator {
    add(a, b) { return a + b; }
    subtract(a, b) { return a - b; }
    multiply(a, b) { return a * b; }
    divide(a, b) { return a / b; }
}

class ScientificCalculator {
    sin(x, angleMode) { /* ... */ }
    cos(x, angleMode) { /* ... */ }
    tan(x, angleMode) { /* ... */ }
    log(x) { /* ... */ }
}

class StatisticsCalculator {
    mean(numbers) { /* ... */ }
    median(numbers) { /* ... */ }
    standardDeviation(numbers) { /* ... */ }
}

// 필요한 기능만 조합
class Calculator {
    constructor() {
        this.basic = new BasicCalculator();
        this.scientific = new ScientificCalculator();
        // statistics는 필요할 때만 추가
    }
}
```

#### ❌ Bad Example
```javascript
// 모든 기능을 하나의 거대한 인터페이스에
class Calculator {
    add(a, b) { /* ... */ }
    subtract(a, b) { /* ... */ }
    sin(x) { /* ... */ }
    cos(x) { /* ... */ }
    mean(numbers) { /* ... */ }
    median(numbers) { /* ... */ }
    // ... 수십 개의 메서드
}
```

### 2.5 Dependency Inversion Principle (의존성 역전 원칙)

**규칙**: 고수준 모듈은 저수준 모듈에 의존하지 않아야 한다. 둘 다 추상화에 의존해야 한다.

#### ✅ Good Example
```javascript
// 추상화 (인터페이스)
class DisplayInterface {
    show(value) {
        throw new Error('Must implement show method');
    }
}

// 저수준 모듈
class DOMDisplay extends DisplayInterface {
    constructor(element) {
        super();
        this.element = element;
    }
    
    show(value) {
        this.element.textContent = value;
    }
}

class ConsoleDisplay extends DisplayInterface {
    show(value) {
        console.log(value);
    }
}

// 고수준 모듈 - 추상화에 의존
class CalculatorController {
    constructor(display) {
        this.display = display; // DisplayInterface에 의존
        this.calculator = new Calculator();
    }
    
    calculate(expression) {
        const result = this.calculator.evaluate(expression);
        this.display.show(result); // 구체적인 구현 몰라도 됨
    }
}

// 의존성 주입
const domDisplay = new DOMDisplay(document.getElementById('display'));
const controller = new CalculatorController(domDisplay);

// 테스트 시 쉽게 교체 가능
const consoleDisplay = new ConsoleDisplay();
const testController = new CalculatorController(consoleDisplay);
```

---

## 3. 코드 품질 기준

### 3.1 함수 작성 규칙
- **함수 길이**: 최대 20줄 이내
- **매개변수**: 최대 3개 이내 (그 이상은 객체로 전달)
- **중첩 깊이**: 최대 3단계 이내
- **순수 함수**: 가능한 한 부작용 없는 순수 함수로 작성

### 3.2 네이밍 컨벤션
```javascript
// 클래스: PascalCase
class Calculator { }
class MathFunction { }

// 함수/메서드: camelCase (동사로 시작)
function calculateResult() { }
function parseExpression() { }

// 상수: UPPER_SNAKE_CASE
const MAX_DISPLAY_LENGTH = 15;
const ERROR_MESSAGES = { };

// 변수: camelCase
let currentValue = 0;
const angleMode = 'DEG';

// Private 멤버: _ prefix
class Calculator {
    _internalState = {};
    _validateInput(value) { }
}

// Boolean: is, has, can으로 시작
const isValid = true;
const hasError = false;
const canCalculate = true;
```

### 3.3 주석 규칙
```javascript
/**
 * JSDoc 스타일 주석 사용
 * @param {number} a - 첫 번째 피연산자
 * @param {number} b - 두 번째 피연산자
 * @returns {number} 두 수의 합
 * @throws {Error} 입력이 숫자가 아닐 때
 */
function add(a, b) {
    if (typeof a !== 'number' || typeof b !== 'number') {
        throw new Error('Both arguments must be numbers');
    }
    return a + b;
}

// 복잡한 로직에만 주석 추가 (자명한 코드는 주석 불필요)
// ❌ Bad
const sum = a + b; // a와 b를 더함

// ✅ Good
// Shunting Yard 알고리즘으로 중위 표기법을 후위 표기법으로 변환
const postfix = this.infixToPostfix(tokens);
```

---

## 4. 개발 워크플로우

### 4.1 기능 개발 순서

```
1. 요구사항 분석
   ↓
2. 테스트 케이스 작성 (TDD Red)
   ↓
3. 최소 구현 (TDD Green)
   ↓
4. SOLID 원칙 검토
   ↓
5. 리팩토링 (TDD Refactor)
   ↓
6. 코드 리뷰
   ↓
7. 커밋 & 푸시
```

### 4.2 커밋 메시지 컨벤션

```
<type>(<scope>): <subject>

<body>

<footer>
```

**Type**:
- `feat`: 새로운 기능
- `fix`: 버그 수정
- `test`: 테스트 추가/수정
- `refactor`: 리팩토링
- `docs`: 문서 수정
- `style`: 코드 포맷팅
- `chore`: 빌드/설정 변경

**예시**:
```
feat(calculator): Add basic arithmetic operations

- Implement add, subtract, multiply, divide methods
- Follow TDD approach with comprehensive test cases
- Apply Single Responsibility Principle

Closes #1
```

### 4.3 브랜치 전략

```
main (배포용)
  ↑
develop (개발용)
  ↑
feature/calculator-core
feature/math-functions
feature/expression-parser
```

---

## 5. 테스트 프레임워크 설정

### 5.1 선택된 프레임워크
- **Jest**: JavaScript 테스트 프레임워크

### 5.2 설치 및 설정

```bash
npm init -y
npm install --save-dev jest @types/jest
```

```json
// package.json
{
  "scripts": {
    "test": "jest",
    "test:watch": "jest --watch",
    "test:coverage": "jest --coverage"
  },
  "jest": {
    "testEnvironment": "node",
    "coverageThreshold": {
      "global": {
        "branches": 90,
        "functions": 90,
        "lines": 90,
        "statements": 90
      }
    }
  }
}
```

### 5.3 테스트 실행

```bash
# 모든 테스트 실행
npm test

# Watch 모드 (파일 변경 시 자동 실행)
npm run test:watch

# 커버리지 리포트
npm run test:coverage
```

---

## 6. 코드 리뷰 체크리스트

### 6.1 TDD 준수
- [ ] 모든 코어 로직에 테스트가 있는가?
- [ ] 테스트가 먼저 작성되었는가?
- [ ] 테스트 커버리지가 90% 이상인가?
- [ ] 엣지 케이스가 모두 테스트되었는가?

### 6.2 SOLID 원칙 준수
- [ ] 각 클래스가 단일 책임을 가지는가? (SRP)
- [ ] 확장 가능하게 설계되었는가? (OCP)
- [ ] 상속 관계가 올바른가? (LSP)
- [ ] 인터페이스가 적절히 분리되었는가? (ISP)
- [ ] 의존성이 추상화에 의존하는가? (DIP)

### 6.3 코드 품질
- [ ] 함수가 20줄 이내인가?
- [ ] 매개변수가 3개 이하인가?
- [ ] 네이밍이 명확한가?
- [ ] 주석이 적절한가?
- [ ] 중복 코드가 없는가?

---

## 7. 참고 자료

### 7.1 TDD
- [Test Driven Development by Kent Beck](https://www.amazon.com/Test-Driven-Development-Kent-Beck/dp/0321146530)
- [Jest Documentation](https://jestjs.io/docs/getting-started)

### 7.2 SOLID
- [Clean Code by Robert C. Martin](https://www.amazon.com/Clean-Code-Handbook-Software-Craftsmanship/dp/0132350882)
- [SOLID Principles](https://en.wikipedia.org/wiki/SOLID)

### 7.3 JavaScript Best Practices
- [Airbnb JavaScript Style Guide](https://github.com/airbnb/javascript)
- [Clean Code JavaScript](https://github.com/ryanmcdermott/clean-code-javascript)

---

**문서 버전**: 1.0  
**최종 수정일**: 2025-12-23  
**필수 준수 사항**: 모든 개발자는 이 규칙을 반드시 따라야 합니다.
