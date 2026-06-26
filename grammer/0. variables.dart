// https://dart.dev/language/variables
// dart run 'grammer/0. variables.dart'
void main() {

  // 변수는 참조를 저장한다.
  // Dart에서 변수는 값을 직접 저장하는 것이 아니라 "객체에 대한 참조"를 저장한다.
  // 따라서 변수의 타입과 선언 방식에 따라 유연성과 타입 안정성이 달라진다.
  // 객체가 하나의 타입으로 제한되지 않는다면 Object or dynamic 타입으로 선언한다.

  // 1. 타입 추론 (가장 기본)
  // - var 사용 시 컴파일러가 타입을 자동으로 추론'
  // name이라는 변수는 'Bob'이라는 값을 가진 String 객체를 참조하고 있다.
  var name = 'Bob';

  // 2. 명시적 타입 선언
  // - 타입을 직접 지정하여 명확성과 안정성 확보
  String name1 = 'Bob';

  // 3. Object 타입
  // - 모든 객체를 받을 수 있는 상위 타입 (타입 안정성은 유지, 여러 타입 빋을 수 있음)
  Object name2 = 'Bob';

  // 4. dynamic 타입
  // - 어떤 타입이든 허용 (컴파일 타입 체크 X → 런타임에 오류 가능)
  dynamic name3 = 'Bob';
}

