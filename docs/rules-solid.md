# SOLID 원칙

## 개요

SOLID는 객체지향 설계의 5가지 핵심 원칙입니다. 이 원칙들을 따르면 유지보수가 쉽고, 확장 가능하며, 테스트하기 쉬운 코드를 작성할 수 있습니다.

---

## 1. SRP (Single Responsibility Principle)
### 단일 책임 원칙

**원칙**: 하나의 클래스는 하나의 책임만 가져야 한다.

### ✅ Good Example
```javascript
// 계산만 담당
class Calculator {
    add(a, b) { return a + b; }
    subtract(a, b) { return a - b; }
    multiply(a, b) { return a * b; }
    divide(a, b) { 
        if (b === 0) throw new Error('Division by zero');
        return a / b; 
    }
}

// 디스플레이만 담당
class Display {
    constructor(element) {
        this.element = element;
    }
    
    show(value) {
        this.element.textContent = value;
    }
    
    clear() {
        this.element.textContent = '0';
    }
}

// 히스토리만 담당
class HistoryManager {
    constructor() {
        this.history = [];
    }
    
    add(entry) {
        this.history.push(entry);
    }
    
    getAll() {
        return [...this.history];
    }
    
    clear() {
        this.history = [];
    }
}
```

### ❌ Bad Example
```javascript
// 계산, 디스플레이, 히스토리를 모두 담당 (책임 과다)
class Calculator {
    constructor() {
        this.display = document.getElementById('display');
        this.history = [];
    }
    
    add(a, b) { 
        return a + b; 
    }
    
    // 디스플레이 책임
    showResult(value) {
        this.display.textContent = value;
    }
    
    // 히스토리 책임
    saveHistory(entry) {
        this.history.push(entry);
    }
}
```

---

## 2. OCP (Open/Closed Principle)
### 개방-폐쇄 원칙

**원칙**: 확장에는 열려있고, 수정에는 닫혀있어야 한다.

### ✅ Good Example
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

class SubtractOperation extends Operation {
    execute(a, b) { return a - b; }
}

class MultiplyOperation extends Operation {
    execute(a, b) { return a * b; }
}

class DivideOperation extends Operation {
    execute(a, b) {
        if (b === 0) throw new Error('Division by zero');
        return a / b;
    }
}

class PowerOperation extends Operation {
    execute(a, b) { return Math.pow(a, b); }
}

// 계산기는 연산을 등록하고 실행만 함
class Calculator {
    constructor() {
        this.operations = new Map();
    }
    
    registerOperation(symbol, operation) {
        this.operations.set(symbol, operation);
    }
    
    calculate(a, symbol, b) {
        const operation = this.operations.get(symbol);
        if (!operation) {
            throw new Error(`Unknown operation: ${symbol}`);
        }
        return operation.execute(a, b);
    }
}

// 사용
const calc = new Calculator();
calc.registerOperation('+', new AddOperation());
calc.registerOperation('-', new SubtractOperation());
calc.registerOperation('×', new MultiplyOperation());
calc.registerOperation('÷', new DivideOperation());
calc.registerOperation('^', new PowerOperation()); // 새 연산 추가

calc.calculate(2, '+', 3); // 5
calc.calculate(2, '^', 3); // 8
```

### ❌ Bad Example
```javascript
// 새 연산 추가 시 기존 코드 수정 필요
class Calculator {
    calculate(a, operator, b) {
        if (operator === '+') return a + b;
        if (operator === '-') return a - b;
        if (operator === '×') return a * b;
        if (operator === '÷') return a / b;
        // 새 연산 추가 시 여기를 수정해야 함
        if (operator === '^') return Math.pow(a, b);
    }
}
```

---

## 3. LSP (Liskov Substitution Principle)
### 리스코프 치환 원칙

**원칙**: 자식 클래스는 부모 클래스를 대체할 수 있어야 한다.

### ✅ Good Example
```javascript
class MathFunction {
    calculate(value, angleMode) {
        throw new Error('Must implement calculate method');
    }
    
    getName() {
        throw new Error('Must implement getName method');
    }
}

class SinFunction extends MathFunction {
    calculate(value, angleMode = 'DEG') {
        const rad = angleMode === 'DEG' ? value * Math.PI / 180 : value;
        return Math.sin(rad);
    }
    
    getName() {
        return 'sin';
    }
}

class CosFunction extends MathFunction {
    calculate(value, angleMode = 'DEG') {
        const rad = angleMode === 'DEG' ? value * Math.PI / 180 : value;
        return Math.cos(rad);
    }
    
    getName() {
        return 'cos';
    }
}

class LnFunction extends MathFunction {
    calculate(value, angleMode = 'DEG') {
        // angleMode는 사용하지 않지만 인터페이스 일관성 유지
        if (value <= 0) throw new Error('Logarithm of non-positive number');
        return Math.log(value);
    }
    
    getName() {
        return 'ln';
    }
}

// 부모 타입으로 자식 객체 사용 가능
function executeMathFunction(mathFunc, value, angleMode) {
    console.log(`${mathFunc.getName()}(${value}) = ${mathFunc.calculate(value, angleMode)}`);
}

const sin = new SinFunction();
const cos = new CosFunction();
const ln = new LnFunction();

executeMathFunction(sin, 30, 'DEG'); // sin(30) = 0.5
executeMathFunction(cos, 0, 'DEG');  // cos(0) = 1
executeMathFunction(ln, Math.E, 'DEG'); // ln(2.718...) = 1
```

### ❌ Bad Example
```javascript
class MathFunction {
    calculate(value) {
        throw new Error('Must implement');
    }
}

class SinFunction extends MathFunction {
    // angleMode 필요하지만 부모와 시그니처 다름
    calculate(value, angleMode) {
        const rad = angleMode === 'DEG' ? value * Math.PI / 180 : value;
        return Math.sin(rad);
    }
}

// 부모 타입으로 사용 시 문제 발생
function executeMathFunction(mathFunc, value) {
    return mathFunc.calculate(value); // SinFunction은 angleMode 필요!
}
```

---

## 4. ISP (Interface Segregation Principle)
### 인터페이스 분리 원칙

**원칙**: 클라이언트는 사용하지 않는 인터페이스에 의존하지 않아야 한다.

### ✅ Good Example
```javascript
// 작은 인터페이스로 분리
class BasicCalculator {
    add(a, b) { return a + b; }
    subtract(a, b) { return a - b; }
    multiply(a, b) { return a * b; }
    divide(a, b) { 
        if (b === 0) throw new Error('Division by zero');
        return a / b; 
    }
}

class ScientificCalculator {
    constructor() {
        this.angleMode = 'DEG';
    }
    
    setAngleMode(mode) {
        this.angleMode = mode;
    }
    
    sin(x) {
        const rad = this.angleMode === 'DEG' ? x * Math.PI / 180 : x;
        return Math.sin(rad);
    }
    
    cos(x) {
        const rad = this.angleMode === 'DEG' ? x * Math.PI / 180 : x;
        return Math.cos(rad);
    }
    
    tan(x) {
        const rad = this.angleMode === 'DEG' ? x * Math.PI / 180 : x;
        return Math.tan(rad);
    }
    
    log(x) { return Math.log(x); }
    log10(x) { return Math.log10(x); }
}

class StatisticsCalculator {
    mean(numbers) {
        return numbers.reduce((a, b) => a + b, 0) / numbers.length;
    }
    
    median(numbers) {
        const sorted = [...numbers].sort((a, b) => a - b);
        const mid = Math.floor(sorted.length / 2);
        return sorted.length % 2 === 0
            ? (sorted[mid - 1] + sorted[mid]) / 2
            : sorted[mid];
    }
    
    standardDeviation(numbers) {
        const avg = this.mean(numbers);
        const squareDiffs = numbers.map(n => Math.pow(n - avg, 2));
        return Math.sqrt(this.mean(squareDiffs));
    }
}

// 필요한 기능만 조합
class Calculator {
    constructor() {
        this.basic = new BasicCalculator();
        this.scientific = new ScientificCalculator();
        // statistics는 필요할 때만 추가
    }
    
    // 기본 연산
    add(a, b) { return this.basic.add(a, b); }
    subtract(a, b) { return this.basic.subtract(a, b); }
    
    // 과학 연산
    sin(x) { return this.scientific.sin(x); }
    cos(x) { return this.scientific.cos(x); }
}
```

### ❌ Bad Example
```javascript
// 모든 기능을 하나의 거대한 클래스에
class Calculator {
    // 기본 연산
    add(a, b) { /* ... */ }
    subtract(a, b) { /* ... */ }
    multiply(a, b) { /* ... */ }
    divide(a, b) { /* ... */ }
    
    // 과학 연산
    sin(x) { /* ... */ }
    cos(x) { /* ... */ }
    tan(x) { /* ... */ }
    log(x) { /* ... */ }
    
    // 통계 연산
    mean(numbers) { /* ... */ }
    median(numbers) { /* ... */ }
    standardDeviation(numbers) { /* ... */ }
    
    // ... 수십 개의 메서드
}

// 기본 계산만 필요한 클라이언트도 모든 메서드에 의존
```

---

## 5. DIP (Dependency Inversion Principle)
### 의존성 역전 원칙

**원칙**: 고수준 모듈은 저수준 모듈에 의존하지 않아야 한다. 둘 다 추상화에 의존해야 한다.

### ✅ Good Example
```javascript
// 추상화 (인터페이스)
class DisplayInterface {
    show(value) {
        throw new Error('Must implement show method');
    }
    
    clear() {
        throw new Error('Must implement clear method');
    }
}

// 저수준 모듈 - 구체적 구현
class DOMDisplay extends DisplayInterface {
    constructor(element) {
        super();
        this.element = element;
    }
    
    show(value) {
        this.element.textContent = value;
    }
    
    clear() {
        this.element.textContent = '0';
    }
}

class ConsoleDisplay extends DisplayInterface {
    show(value) {
        console.log(`Display: ${value}`);
    }
    
    clear() {
        console.log('Display cleared');
    }
}

class MemoryDisplay extends DisplayInterface {
    constructor() {
        super();
        this.value = '0';
    }
    
    show(value) {
        this.value = String(value);
    }
    
    clear() {
        this.value = '0';
    }
    
    getValue() {
        return this.value;
    }
}

// 고수준 모듈 - 추상화에 의존
class CalculatorController {
    constructor(calculator, display) {
        this.calculator = calculator; // Calculator 인터페이스에 의존
        this.display = display;       // DisplayInterface에 의존
    }
    
    performCalculation(a, operator, b) {
        try {
            const result = this.calculator.calculate(a, operator, b);
            this.display.show(result);
            return result;
        } catch (error) {
            this.display.show('Error');
            throw error;
        }
    }
    
    clear() {
        this.display.clear();
    }
}

// 의존성 주입 - 실제 사용
const calculator = new Calculator();
const domDisplay = new DOMDisplay(document.getElementById('display'));
const controller = new CalculatorController(calculator, domDisplay);

// 테스트 시 쉽게 교체 가능
const consoleDisplay = new ConsoleDisplay();
const testController = new CalculatorController(calculator, consoleDisplay);

// 메모리 디스플레이로도 교체 가능
const memoryDisplay = new MemoryDisplay();
const memController = new CalculatorController(calculator, memoryDisplay);
```

### ❌ Bad Example
```javascript
// 고수준 모듈이 저수준 모듈에 직접 의존
class CalculatorController {
    constructor() {
        this.calculator = new Calculator();
        // DOM에 직접 의존 (테스트 어려움)
        this.displayElement = document.getElementById('display');
    }
    
    performCalculation(a, operator, b) {
        const result = this.calculator.calculate(a, operator, b);
        // 구체적인 구현에 의존
        this.displayElement.textContent = result;
    }
}

// 테스트 시 DOM 필요, 다른 디스플레이로 교체 불가
```

---

## 실전 적용 예시

### 계산기 아키텍처 (SOLID 적용)

```javascript
// 1. SRP - 각 클래스는 단일 책임
class Calculator {
    constructor(operationRegistry) {
        this.operationRegistry = operationRegistry;
    }
    
    calculate(a, operator, b) {
        return this.operationRegistry.execute(operator, a, b);
    }
}

// 2. OCP - 새 연산 추가 시 확장만
class OperationRegistry {
    constructor() {
        this.operations = new Map();
    }
    
    register(symbol, operation) {
        this.operations.set(symbol, operation);
    }
    
    execute(symbol, a, b) {
        const operation = this.operations.get(symbol);
        if (!operation) throw new Error(`Unknown operation: ${symbol}`);
        return operation.execute(a, b);
    }
}

// 3. LSP - 모든 연산은 Operation을 대체 가능
class Operation {
    execute(a, b) {
        throw new Error('Must implement');
    }
}

class AddOperation extends Operation {
    execute(a, b) { return a + b; }
}

// 4. ISP - 작은 인터페이스로 분리
class DisplayInterface {
    show(value) { throw new Error('Must implement'); }
}

class HistoryInterface {
    add(entry) { throw new Error('Must implement'); }
}

// 5. DIP - 추상화에 의존
class CalculatorApp {
    constructor(calculator, display, history) {
        this.calculator = calculator;
        this.display = display;
        this.history = history;
    }
    
    calculate(a, operator, b) {
        const result = this.calculator.calculate(a, operator, b);
        this.display.show(result);
        this.history.add(`${a} ${operator} ${b} = ${result}`);
        return result;
    }
}
```

---

## 체크리스트

코드 작성 시 다음을 확인하세요:

### SRP
- [ ] 각 클래스가 하나의 책임만 가지는가?
- [ ] 클래스 변경 이유가 하나뿐인가?

### OCP
- [ ] 새 기능 추가 시 기존 코드 수정이 필요한가?
- [ ] 확장 포인트가 명확한가?

### LSP
- [ ] 자식 클래스가 부모 클래스를 완전히 대체할 수 있는가?
- [ ] 메서드 시그니처가 일관적인가?

### ISP
- [ ] 사용하지 않는 메서드에 의존하고 있지 않은가?
- [ ] 인터페이스가 적절히 분리되어 있는가?

### DIP
- [ ] 구체적인 구현이 아닌 추상화에 의존하는가?
- [ ] 의존성 주입을 사용하는가?

---

## 참고 자료

- [Clean Code by Robert C. Martin](https://www.amazon.com/Clean-Code-Handbook-Software-Craftsmanship/dp/0132350882)
- [SOLID Principles](https://en.wikipedia.org/wiki/SOLID)
- [Clean Code JavaScript](https://github.com/ryanmcdermott/clean-code-javascript)
