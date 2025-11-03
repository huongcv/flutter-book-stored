# Hướng Dẫn Ngôn Ngữ Dart

## 📚 Giới Thiệu
Dart là ngôn ngữ lập trình được phát triển bởi Google, được thiết kế để xây dựng ứng dụng mobile, web và desktop. Dart là ngôn ngữ chính thức để phát triển ứng dụng Flutter.

---

## 1. 🎯 Cú Pháp Cơ Bản

### 1.1 Biến (Variables)
```dart
// Khai báo biến với var
var name = 'John Doe';
var age = 25;

// Khai báo với kiểu dữ liệu cụ thể
String firstName = 'Jane';
int year = 2024;
double price = 99.99;
bool isActive = true;

// Hằng số
const pi = 3.14159;  // Compile-time constant
final currentTime = DateTime.now();  // Runtime constant

// Dynamic và Object
dynamic dynamicVar = 'Hello';
dynamicVar = 123;  // OK - có thể thay đổi kiểu

Object objectVar = 'World';
// objectVar.length;  // Lỗi - cần cast về String
```

### 1.2 Kiểu Dữ Liệu (Data Types)
```dart
// Numbers
int integer = 42;
double decimal = 3.14;
num number = 100;  // Có thể là int hoặc double

// Strings
String text = 'Hello Dart';
String multiline = '''
  Đây là văn bản
  nhiều dòng
''';
String interpolation = 'Tôi ${age} tuổi';

// Booleans
bool isTrue = true;
bool isFalse = false;

// Lists
List<int> numbers = [1, 2, 3, 4, 5];
var fruits = ['apple', 'banana', 'orange'];

// Maps
Map<String, int> scores = {
  'Alice': 90,
  'Bob': 85,
  'Charlie': 95
};

// Sets
Set<String> uniqueNames = {'Alice', 'Bob', 'Charlie'};
```

### 1.3 Hàm (Functions)
```dart
// Hàm cơ bản
int add(int a, int b) {
  return a + b;
}

// Arrow function
int multiply(int a, int b) => a * b;

// Optional parameters
void greet(String name, [String? title]) {
  if (title != null) {
    print('Hello $title $name');
  } else {
    print('Hello $name');
  }
}

// Named parameters
void createUser({
  required String name,
  required String email,
  int age = 18,
  bool isActive = true,
}) {
  print('User: $name, Email: $email, Age: $age');
}

// Gọi hàm với named parameters
createUser(name: 'John', email: 'john@example.com', age: 25);

// First-class functions
var myFunc = (int x) => x * 2;
List<int> doubled = [1, 2, 3].map(myFunc).toList();
```

### 1.4 Vòng Lặp (Loops)
```dart
// For loop
for (int i = 0; i < 5; i++) {
  print('Index: $i');
}

// For-in loop
List<String> colors = ['red', 'green', 'blue'];
for (String color in colors) {
  print('Color: $color');
}

// While loop
int count = 0;
while (count < 3) {
  print('Count: $count');
  count++;
}

// Do-while loop
int num = 0;
do {
  print('Number: $num');
  num++;
} while (num < 3);

// forEach với lambda
colors.forEach((color) => print(color.toUpperCase()));
```

### 1.5 Điều Kiện (Conditionals)
```dart
// If-else statement
int score = 85;
if (score >= 90) {
  print('Xuất sắc');
} else if (score >= 70) {
  print('Khá');
} else {
  print('Cần cải thiện');
}

// Ternary operator
String result = score >= 60 ? 'Đậu' : 'Trượt';

// Switch-case
String grade = 'A';
switch (grade) {
  case 'A':
    print('Excellent');
    break;
  case 'B':
    print('Good');
    break;
  case 'C':
    print('Average');
    break;
  default:
    print('Unknown grade');
}

// Null-aware operators
String? name;
String displayName = name ?? 'Guest';  // Nếu name null thì dùng 'Guest'
```

---

## 2. 🏗️ Lập Trình Hướng Đối Tượng

### 2.1 Class và Object
```dart
// Định nghĩa class
class Person {
  // Properties
  String name;
  int age;
  String? _ssn;  // Private property (bắt đầu với _)
  
  // Constructor
  Person(this.name, this.age);
  
  // Named constructor
  Person.guest() : name = 'Guest', age = 0;
  
  // Getter và Setter
  String? get ssn => _ssn;
  set ssn(String? value) {
    if (value != null && value.length == 9) {
      _ssn = value;
    }
  }
  
  // Methods
  void introduce() {
    print('Hi, I am $name, $age years old');
  }
  
  // Override toString
  @override
  String toString() => 'Person(name: $name, age: $age)';
}

// Sử dụng class
void main() {
  // Tạo object
  var person1 = Person('Alice', 25);
  person1.introduce();
  
  // Named constructor
  var guest = Person.guest();
  
  // Cascade notation
  var person2 = Person('Bob', 30)
    ..ssn = '123456789'
    ..introduce();
}
```

### 2.2 Inheritance (Kế thừa)
```dart
// Base class
class Animal {
  String name;
  int age;
  
  Animal(this.name, this.age);
  
  void makeSound() {
    print('Animal makes a sound');
  }
  
  void eat() {
    print('$name is eating');
  }
}

// Derived class
class Dog extends Animal {
  String breed;
  
  // Constructor với super
  Dog(String name, int age, this.breed) : super(name, age);
  
  // Override method
  @override
  void makeSound() {
    print('$name barks: Woof!');
  }
  
  // Additional method
  void wagTail() {
    print('$name is wagging tail');
  }
}

// Multi-level inheritance
class Puppy extends Dog {
  bool isTrained;
  
  Puppy(String name, int age, String breed, this.isTrained) 
    : super(name, age, breed);
  
  @override
  void makeSound() {
    print('$name makes cute puppy sounds');
  }
}

void main() {
  var dog = Dog('Max', 3, 'Golden Retriever');
  dog.makeSound();  // Max barks: Woof!
  dog.eat();        // Max is eating
  dog.wagTail();    // Max is wagging tail
}
```

### 2.3 Interface
```dart
// Dart không có từ khóa interface, mọi class đều có thể là interface
// Sử dụng abstract class để định nghĩa interface

abstract class Flyable {
  void fly();
}

abstract class Swimmable {
  void swim();
}

// Implement multiple interfaces
class Duck implements Flyable, Swimmable {
  @override
  void fly() {
    print('Duck is flying');
  }
  
  @override
  void swim() {
    print('Duck is swimming');
  }
}

// Interface với properties
abstract class Vehicle {
  String get brand;
  int get year;
  void start();
  void stop();
}

class Car implements Vehicle {
  @override
  String brand;
  
  @override
  int year;
  
  Car(this.brand, this.year);
  
  @override
  void start() {
    print('$brand car starting...');
  }
  
  @override
  void stop() {
    print('$brand car stopping...');
  }
}
```

### 2.4 Abstract Class
```dart
// Abstract class
abstract class Shape {
  // Abstract methods (không có implementation)
  double calculateArea();
  double calculatePerimeter();
  
  // Concrete method (có implementation)
  void displayInfo() {
    print('Area: ${calculateArea()}');
    print('Perimeter: ${calculatePerimeter()}');
  }
}

// Concrete class extends abstract class
class Rectangle extends Shape {
  double width;
  double height;
  
  Rectangle(this.width, this.height);
  
  @override
  double calculateArea() => width * height;
  
  @override
  double calculatePerimeter() => 2 * (width + height);
}

class Circle extends Shape {
  double radius;
  static const pi = 3.14159;
  
  Circle(this.radius);
  
  @override
  double calculateArea() => pi * radius * radius;
  
  @override
  double calculatePerimeter() => 2 * pi * radius;
}

// Factory pattern với abstract class
abstract class Logger {
  void log(String message);
  
  // Factory constructor
  factory Logger(String type) {
    switch (type) {
      case 'console':
        return ConsoleLogger();
      case 'file':
        return FileLogger();
      default:
        throw ArgumentError('Invalid logger type');
    }
  }
}

class ConsoleLogger implements Logger {
  @override
  void log(String message) {
    print('Console: $message');
  }
}

class FileLogger implements Logger {
  @override
  void log(String message) {
    // Write to file logic
    print('File: $message');
  }
}
```

---

## 3. 🛡️ Null Safety

### 3.1 Nullable và Non-nullable Types
```dart
// Non-nullable - không thể null
String name = 'John';  // KHÔNG THỂ gán null
// name = null;  // Compile error

// Nullable - có thể null
String? nickname;  // Có thể null
nickname = 'Johnny';
nickname = null;  // OK

// Late initialization
late String description;
// Có thể khởi tạo sau, nhưng phải khởi tạo trước khi sử dụng
void initialize() {
  description = 'This is a description';
}

// Required parameters
class User {
  final String name;
  final String? email;
  
  User({required this.name, this.email});
}
```

### 3.2 Null-aware Operators
```dart
String? nullableString;

// Null-aware access (?.)
int? length = nullableString?.length;

// Null-coalescing operator (??)
String displayString = nullableString ?? 'Default Value';

// Null-coalescing assignment (??=)
nullableString ??= 'Assigned Value';  // Chỉ gán nếu null

// Cascade với null-aware
nullableString
  ?..trim()
  ..toUpperCase();

// Bang operator (!) - assert not null
String nonNull = nullableString!;  // Throws nếu null
```

---

## 4. ⚡ Asynchronous Programming

### 4.1 Async/Await
```dart
// Async function trả về Future
Future<String> fetchUserData() async {
  // Simulate network delay
  await Future.delayed(Duration(seconds: 2));
  return 'User data loaded';
}

// Sử dụng async function
void loadData() async {
  print('Loading...');
  String data = await fetchUserData();
  print(data);
}

// Error handling với try-catch
Future<void> fetchWithErrorHandling() async {
  try {
    String result = await fetchUserData();
    print('Success: $result');
  } catch (e) {
    print('Error: $e');
  } finally {
    print('Cleanup');
  }
}

// Async với multiple awaits
Future<void> processMultipleData() async {
  String user = await fetchUserData();
  String profile = await fetchProfile();
  String settings = await fetchSettings();
  
  print('All data loaded');
}
```

### 4.2 Future
```dart
// Tạo Future
Future<int> calculateSum(int a, int b) {
  return Future.delayed(
    Duration(seconds: 1),
    () => a + b,
  );
}

// Future.value - trả về ngay lập tức
Future<String> immediateValue() => Future.value('Immediate');

// Future.error
Future<void> throwError() => Future.error('Something went wrong');

// Chaining với then, catchError, whenComplete
void handleFuture() {
  calculateSum(5, 3)
    .then((result) => print('Sum: $result'))
    .catchError((error) => print('Error: $error'))
    .whenComplete(() => print('Done'));
}

// Future.wait - chờ nhiều futures
Future<void> waitForMultiple() async {
  List<Future<String>> futures = [
    fetchUserData(),
    fetchProfile(),
    fetchSettings(),
  ];
  
  List<String> results = await Future.wait(futures);
  print('All results: $results');
}

// FutureOr - có thể sync hoặc async
import 'dart:async';

FutureOr<int> getValue(bool async) {
  if (async) {
    return Future.value(42);
  } else {
    return 42;
  }
}
```

### 4.3 Stream
```dart
// Tạo Stream
Stream<int> countStream() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;  // Emit value
  }
}

// Listen to Stream
void listenToStream() {
  countStream().listen(
    (data) => print('Received: $data'),
    onError: (error) => print('Error: $error'),
    onDone: () => print('Stream closed'),
  );
}

// Async generator với yield*
Stream<int> combinedStream() async* {
  yield* countStream();
  yield* Stream.fromIterable([10, 20, 30]);
}

// StreamController
import 'dart:async';

class EventBus {
  final _controller = StreamController<String>.broadcast();
  
  Stream<String> get events => _controller.stream;
  
  void addEvent(String event) {
    _controller.add(event);
  }
  
  void dispose() {
    _controller.close();
  }
}

// Stream transformations
void transformStream() async {
  Stream<int> numbers = countStream();
  
  // Map
  Stream<String> strings = numbers.map((n) => 'Number: $n');
  
  // Where (filter)
  Stream<int> evenNumbers = numbers.where((n) => n % 2 == 0);
  
  // Take
  Stream<int> firstThree = numbers.take(3);
  
  // Async for-in loop
  await for (int value in numbers) {
    print('Value: $value');
    if (value == 3) break;
  }
}

// Broadcast Stream
void broadcastExample() {
  final controller = StreamController<int>.broadcast();
  
  // Multiple listeners
  controller.stream.listen((data) => print('Listener 1: $data'));
  controller.stream.listen((data) => print('Listener 2: $data'));
  
  controller.add(1);
  controller.add(2);
  controller.close();
}
```

---

## 5. 🔧 Advanced Features

### 5.1 Extension Methods
```dart
// Extension on String
extension StringExtensions on String {
  // Add new methods
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
  
  bool get isEmail {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }
  
  String repeat(int times) {
    return List.filled(times, this).join();
  }
}

// Extension on List
extension ListExtensions<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
  
  T? get lastOrNull => isEmpty ? null : last;
  
  List<T> unique() => toSet().toList();
  
  List<List<T>> chunk(int size) {
    List<List<T>> chunks = [];
    for (int i = 0; i < length; i += size) {
      int end = (i + size < length) ? i + size : length;
      chunks.add(sublist(i, end));
    }
    return chunks;
  }
}

// Extension on nullable types
extension NullableExtensions<T> on T? {
  bool get isNull => this == null;
  bool get isNotNull => this != null;
  
  R? let<R>(R Function(T) transform) {
    final value = this;
    return value != null ? transform(value) : null;
  }
}

// Sử dụng extensions
void useExtensions() {
  String text = 'hello world';
  print(text.capitalize());  // Hello world
  
  String email = 'user@example.com';
  print(email.isEmail);  // true
  
  List<int> numbers = [1, 2, 2, 3, 3, 4];
  print(numbers.unique());  // [1, 2, 3, 4]
  
  String? nullableText;
  print(nullableText.isNull);  // true
  
  String? result = nullableText?.let((s) => s.toUpperCase());
}
```

### 5.2 Mixins
```dart
// Định nghĩa mixin
mixin Logging {
  void log(String message) {
    print('[${DateTime.now()}] $message');
  }
}

mixin Validatable {
  bool isValid = false;
  
  void validate() {
    // Validation logic
    isValid = true;
    print('Validation completed');
  }
}

// Mixin với constraints
mixin Swimming on Animal {
  void swim() {
    print('$name is swimming');  // Truy cập property từ Animal
  }
}

// Sử dụng mixins
class Animal {
  String name;
  Animal(this.name);
}

class Fish extends Animal with Swimming, Logging {
  Fish(String name) : super(name);
  
  void performActions() {
    swim();
    log('Fish performed swimming');
  }
}

// Multiple mixins
class DataModel with Logging, Validatable {
  String data;
  
  DataModel(this.data) {
    log('DataModel created');
  }
  
  void process() {
    validate();
    if (isValid) {
      log('Processing data: $data');
    }
  }
}

// Mixin composition
mixin CacheManager {
  final Map<String, dynamic> _cache = {};
  
  void cache(String key, dynamic value) {
    _cache[key] = value;
  }
  
  dynamic getFromCache(String key) => _cache[key];
  
  void clearCache() => _cache.clear();
}

class ApiService with Logging, CacheManager {
  Future<String> fetchData(String endpoint) async {
    // Check cache first
    var cached = getFromCache(endpoint);
    if (cached != null) {
      log('Returning cached data');
      return cached;
    }
    
    // Fetch from API
    log('Fetching from API: $endpoint');
    await Future.delayed(Duration(seconds: 1));
    String data = 'API Response';
    
    // Cache the result
    cache(endpoint, data);
    return data;
  }
}
```

### 5.3 Generics
```dart
// Generic class
class Box<T> {
  T value;
  
  Box(this.value);
  
  T getValue() => value;
  
  void setValue(T newValue) {
    value = newValue;
  }
}

// Generic với constraints
class NumberBox<T extends num> {
  T value;
  
  NumberBox(this.value);
  
  T add(T other) => (value + other) as T;
  
  bool isGreaterThan(T other) => value > other;
}

// Generic function
T getFirst<T>(List<T> items) {
  if (items.isEmpty) {
    throw StateError('List is empty');
  }
  return items.first;
}

// Multiple type parameters
class Pair<K, V> {
  K key;
  V value;
  
  Pair(this.key, this.value);
  
  @override
  String toString() => 'Pair($key: $value)';
}

// Generic với methods
class Repository<T> {
  final List<T> _items = [];
  
  void add(T item) => _items.add(item);
  
  T? findWhere(bool Function(T) test) {
    for (var item in _items) {
      if (test(item)) return item;
    }
    return null;
  }
  
  List<T> where(bool Function(T) test) {
    return _items.where(test).toList();
  }
  
  R map<R>(R Function(T) transform) {
    return transform(_items.first);
  }
}

// Sử dụng generics
void useGenerics() {
  // Box với String
  var stringBox = Box<String>('Hello');
  print(stringBox.getValue());
  
  // Box với int
  var intBox = Box<int>(42);
  
  // NumberBox
  var numberBox = NumberBox<double>(10.5);
  print(numberBox.add(5.5));  // 16.0
  
  // Pair
  var pair = Pair<String, int>('Age', 25);
  print(pair);  // Pair(Age: 25)
  
  // Repository
  var userRepo = Repository<User>();
  userRepo.add(User('Alice', 25));
  userRepo.add(User('Bob', 30));
  
  var youngUsers = userRepo.where((user) => user.age < 28);
}

// Type inference với generics
void typeInference() {
  // Dart tự suy luận type
  var numbers = [1, 2, 3];  // List<int>
  var map = {'key': 'value'};  // Map<String, String>
  
  // Generic methods với type inference
  var first = getFirst([1, 2, 3]);  // int
  var name = getFirst(['Alice', 'Bob']);  // String
}
```

### 5.4 Collections
```dart
// List operations
void listOperations() {
  // Tạo List
  List<int> numbers = [1, 2, 3, 4, 5];
  var fruits = <String>['apple', 'banana'];
  List<int> fixed = List.filled(5, 0);
  List<int> generated = List.generate(10, (i) => i * 2);
  
  // Add/Remove
  numbers.add(6);
  numbers.addAll([7, 8, 9]);
  numbers.insert(0, 0);
  numbers.remove(3);
  numbers.removeAt(0);
  numbers.removeLast();
  numbers.removeWhere((n) => n % 2 == 0);
  
  // Access
  int first = numbers.first;
  int last = numbers.last;
  int atIndex = numbers[2];
  
  // Search
  bool contains = numbers.contains(5);
  int index = numbers.indexOf(5);
  int? firstWhere = numbers.firstWhere(
    (n) => n > 3,
    orElse: () => -1,
  );
  
  // Transform
  List<String> strings = numbers.map((n) => 'Num: $n').toList();
  List<int> filtered = numbers.where((n) => n > 3).toList();
  int sum = numbers.reduce((a, b) => a + b);
  int foldSum = numbers.fold(0, (sum, n) => sum + n);
  
  // Sort
  numbers.sort();  // In-place sort
  numbers.sort((a, b) => b.compareTo(a));  // Descending
  
  // Sublist
  List<int> sub = numbers.sublist(1, 4);
  
  // Spread operator
  var combined = [...numbers, ...filtered];
  
  // Collection if
  var conditionalList = [
    1,
    2,
    if (numbers.length > 5) 3,
    4,
  ];
  
  // Collection for
  var doubled = [
    for (var n in numbers) n * 2,
  ];
}

// Set operations
void setOperations() {
  // Tạo Set
  Set<String> colors = {'red', 'green', 'blue'};
  var numbers = <int>{1, 2, 3, 4, 5};
  Set<String> fromList = List.filled(5, 'item').toSet();
  
  // Add/Remove
  colors.add('yellow');
  colors.addAll(['purple', 'orange']);
  colors.remove('red');
  colors.removeWhere((c) => c.startsWith('b'));
  
  // Set operations
  Set<int> set1 = {1, 2, 3};
  Set<int> set2 = {3, 4, 5};
  
  Set<int> union = set1.union(set2);  // {1, 2, 3, 4, 5}
  Set<int> intersection = set1.intersection(set2);  // {3}
  Set<int> difference = set1.difference(set2);  // {1, 2}
  
  // Check membership
  bool contains = colors.contains('blue');
  bool containsAll = colors.containsAll(['red', 'blue']);
}

// Map operations
void mapOperations() {
  // Tạo Map
  Map<String, int> scores = {
    'Alice': 90,
    'Bob': 85,
    'Charlie': 95,
  };
  
  var empty = <String, dynamic>{};
  var fromEntries = Map.fromEntries([
    MapEntry('key1', 'value1'),
    MapEntry('key2', 'value2'),
  ]);
  
  // Add/Update
  scores['David'] = 88;  // Add or update
  scores.putIfAbsent('Eve', () => 92);
  scores.update('Alice', (value) => value + 5);
  scores.updateAll((key, value) => value + 10);
  
  // Remove
  scores.remove('Bob');
  scores.removeWhere((key, value) => value < 90);
  
  // Access
  int? aliceScore = scores['Alice'];
  int bobScore = scores['Bob'] ?? 0;
  
  // Iterate
  scores.forEach((key, value) {
    print('$key: $value');
  });
  
  // Keys and Values
  Iterable<String> keys = scores.keys;
  Iterable<int> values = scores.values;
  List<MapEntry<String, int>> entries = scores.entries.toList();
  
  // Transform
  Map<String, String> stringScores = scores.map(
    (key, value) => MapEntry(key, 'Score: $value'),
  );
  
  // Check
  bool hasAlice = scores.containsKey('Alice');
  bool has90 = scores.containsValue(90);
}

// Iterable methods
void iterableOperations() {
  List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  
  // Lazy operations (trả về Iterable)
  Iterable<int> even = numbers.where((n) => n % 2 == 0);
  Iterable<String> strings = numbers.map((n) => n.toString());
  Iterable<int> taken = numbers.take(5);
  Iterable<int> skipped = numbers.skip(3);
  Iterable<int> takeWhile = numbers.takeWhile((n) => n < 5);
  Iterable<int> skipWhile = numbers.skipWhile((n) => n < 5);
  
  // Chaining operations
  var result = numbers
      .where((n) => n % 2 == 0)
      .map((n) => n * 2)
      .take(3)
      .toList();
  
  // Aggregate operations
  bool anyEven = numbers.any((n) => n % 2 == 0);
  bool allPositive = numbers.every((n) => n > 0);
  int sum = numbers.reduce((a, b) => a + b);
  String joined = numbers.join(', ');
  
  // Convert to other collections
  List<int> list = even.toList();
  Set<int> set = even.toSet();
}
```

---

## 📖 Tổng Kết

Dart là ngôn ngữ mạnh mẽ với nhiều tính năng hiện đại:

### ✅ Ưu điểm chính:
- **Type Safety**: Null safety giúp tránh lỗi null pointer
- **Async Support**: Hỗ trợ tốt cho lập trình bất đồng bộ
- **OOP**: Hỗ trợ đầy đủ các tính năng OOP
- **Flexible**: Extensions, mixins cho phép mở rộng linh hoạt
- **Performance**: Compile to native code, hiệu suất cao

### 🎯 Use Cases:
- **Flutter Apps**: Mobile, Web, Desktop
- **Server-side**: Với Dart SDK
- **Command-line Tools**: Scripts và CLI apps
- **IoT Applications**: Embedded systems

### 📚 Resources:
- [Dart Official Documentation](https://dart.dev/guides)
- [DartPad - Online Editor](https://dartpad.dev/)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- [Dart Packages](https://pub.dev/)

---

*Tài liệu được biên soạn nhằm cung cấp kiến thức từ cơ bản đến nâng cao về ngôn ngữ Dart.*