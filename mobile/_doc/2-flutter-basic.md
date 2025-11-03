# Flutter Cơ Bản: Cấu Trúc Project và Xây Dựng UI
## 📑 Mục lục

- [Flutter Cơ Bản: Cấu Trúc Project và Xây Dựng UI](#flutter-cơ-bản-cấu-trúc-project-và-xây-dựng-ui)
  - [📚 Mục tiêu học tập](#-mục-tiêu-học-tập)
  - [1. 📁 Cấu trúc thư mục dự án Flutter](#1--cấu-trúc-thư-mục-dự-án-flutter)
    - [Cấu trúc tổng quan](#cấu-trúc-tổng-quan)
    - [📌 Thư mục `lib/`](#-thư-mục-lib)
    - [📌 File `pubspecyaml`](#-file-pubspecyaml)
    - [📌 Thư mục `assets/`](#-thư-mục-assets)
  - [2. 🎨 Widget Cơ Bản trong Flutter](#2--widget-cơ-bản-trong-flutter)
    - [2.1 Text Widget](#21-text-widget)
    - [2.2 Container Widget](#22-container-widget)
    - [2.3 Row và Column](#23-row-và-column)
    - [2.4 ListView](#24-listview)
    - [2.5 Stack](#25-stack)
    - [2.6 Image](#26-image)
    - [2.7 Icon](#27-icon)
  - [3. 🔄 StatelessWidget vs StatefulWidget](#3--statelesswidget-vs-statefulwidget)
    - [StatelessWidget](#statelesswidget)
    - [StatefulWidget](#statefulwidget)
    - [Khi nào sử dụng?](#khi-nào-sử-dụng)
  - [4. 🧭 Navigation trong Flutter](#4--navigation-trong-flutter)
    - [4.1 Navigation cơ bản](#41-navigation-cơ-bản)
    - [4.2 Named Routes](#42-named-routes)
    - [4.3 Navigation với callback](#43-navigation-với-callback)
  - [5. 📊 Quản lý State với setState](#5--quản-lý-state-với-setstate)
    - [Nguyên tắc sử dụng setState](#nguyên-tắc-sử-dụng-setstate)
    - [Ví dụ thực tế: Todo List](#ví-dụ-thực-tế-todo-list)
    - [Best Practices với setState](#best-practices-với-setstate)
  - [🎯 Ví dụ tổng hợp: Simple App](#-ví-dụ-tổng-hợp-simple-app)
  - [📖 Tài liệu tham khảo](#-tài-liệu-tham-khảo)
  - [🚀 Next Steps](#-next-steps)

## 📚 Mục tiêu học tập
Hiểu cấu trúc project Flutter và cách xây dựng UI cơ bản thông qua các Widget và quản lý state đơn giản.

---

## 1. 📁 Cấu trúc thư mục dự án Flutter

### Cấu trúc tổng quan
```
my_flutter_app/
├── android/           # Code native Android
├── ios/              # Code native iOS  
├── lib/              # Code Dart chính của ứng dụng
│   └── main.dart     # File khởi động ứng dụng
├── test/             # Unit tests và widget tests
├── assets/           # Tài nguyên (images, fonts, files...)
│   ├── images/
│   └── fonts/
├── pubspec.yaml      # File cấu hình project
└── pubspec.lock      # File lock dependencies
```

### Chi tiết các thành phần quan trọng

#### 📌 Thư mục `lib/`
- **Vai trò**: Chứa toàn bộ code Dart của ứng dụng
- **Cấu trúc phổ biến**:
```
lib/
├── main.dart         # Entry point
├── screens/         # Các màn hình
├── widgets/         # Custom widgets
├── models/          # Data models
├── services/        # API, Database services
└── utils/           # Helper functions
```

#### 📌 File `pubspec.yaml`
```yaml
name: my_app
description: A new Flutter project
version: 1.0.0+1

environment:
  sdk: ">=2.19.0 <3.0.0"

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2
  http: ^0.13.5        # External package example

dev_dependencies:
  flutter_test:
    sdk: flutter

flutter:
  uses-material-design: true
  
  # Khai báo assets
  assets:
    - assets/images/
    - assets/icons/logo.png
  
  # Khai báo fonts
  fonts:
    - family: Roboto
      fonts:
        - asset: assets/fonts/Roboto-Regular.ttf
        - asset: assets/fonts/Roboto-Bold.ttf
          weight: 700
```

#### 📌 Thư mục `assets/`
- **Cách tổ chức**:
```
assets/
├── images/
│   ├── logo.png
│   └── background.jpg
├── fonts/
│   └── CustomFont.ttf
└── data/
    └── config.json
```

- **Sử dụng trong code**:
```dart
// Load image
Image.asset('assets/images/logo.png')

// Load JSON
String jsonString = await rootBundle.loadString('assets/data/config.json');
```

---

## 2. 🎨 Widget Cơ Bản trong Flutter

### 2.1 Text Widget
```dart
// Text đơn giản
Text('Hello Flutter')

// Text với style
Text(
  'Styled Text',
  style: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: Colors.blue,
  ),
)

// Text với nhiều dòng
Text(
  'This is a very long text that will wrap to multiple lines',
  maxLines: 2,
  overflow: TextOverflow.ellipsis,
)
```

### 2.2 Container Widget
```dart
Container(
  width: 200,
  height: 100,
  padding: EdgeInsets.all(16),
  margin: EdgeInsets.symmetric(horizontal: 20),
  decoration: BoxDecoration(
    color: Colors.blue,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.5),
        spreadRadius: 2,
        blurRadius: 5,
        offset: Offset(0, 3),
      ),
    ],
  ),
  child: Text(
    'Container Content',
    style: TextStyle(color: Colors.white),
  ),
)
```

### 2.3 Row và Column

#### Row - Sắp xếp theo chiều ngang
```dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    Icon(Icons.star, color: Colors.yellow),
    Text('5.0'),
    Text('(100 reviews)'),
  ],
)
```

#### Column - Sắp xếp theo chiều dọc
```dart
Column(
  mainAxisAlignment: MainAxisAlignment.start,
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    Text('Title', style: TextStyle(fontSize: 24)),
    SizedBox(height: 8),
    Text('Subtitle'),
    SizedBox(height: 16),
    ElevatedButton(
      onPressed: () {},
      child: Text('Action Button'),
    ),
  ],
)
```

### 2.4 ListView
```dart
// ListView cơ bản
ListView(
  padding: EdgeInsets.all(16),
  children: [
    ListTile(
      leading: Icon(Icons.map),
      title: Text('Map'),
      subtitle: Text('Show map view'),
      trailing: Icon(Icons.arrow_forward),
    ),
    Divider(),
    ListTile(
      leading: Icon(Icons.photo),
      title: Text('Album'),
      subtitle: Text('View photos'),
      trailing: Icon(Icons.arrow_forward),
    ),
  ],
)

// ListView.builder cho danh sách động
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return Card(
      child: ListTile(
        title: Text(items[index].title),
        subtitle: Text(items[index].description),
      ),
    );
  },
)
```

### 2.5 Stack
```dart
Stack(
  alignment: Alignment.center,
  children: [
    // Widget ở dưới
    Container(
      width: 300,
      height: 200,
      color: Colors.blue,
    ),
    // Widget ở trên
    Positioned(
      top: 20,
      right: 20,
      child: Container(
        padding: EdgeInsets.all(8),
        color: Colors.red,
        child: Text('Badge', style: TextStyle(color: Colors.white)),
      ),
    ),
    // Widget ở giữa
    Text(
      'Centered Text',
      style: TextStyle(color: Colors.white, fontSize: 24),
    ),
  ],
)
```

### 2.6 Image
```dart
// Image từ assets
Image.asset(
  'assets/images/logo.png',
  width: 100,
  height: 100,
  fit: BoxFit.cover,
)

// Image từ network
Image.network(
  'https://example.com/image.jpg',
  loadingBuilder: (context, child, loadingProgress) {
    if (loadingProgress == null) return child;
    return CircularProgressIndicator();
  },
  errorBuilder: (context, error, stackTrace) {
    return Icon(Icons.error);
  },
)
```

### 2.7 Icon
```dart
// Icon đơn giản
Icon(Icons.favorite, color: Colors.red)

// Icon với size và color
Icon(
  Icons.settings,
  size: 32,
  color: Colors.grey[700],
)

// IconButton
IconButton(
  icon: Icon(Icons.add_shopping_cart),
  onPressed: () {
    print('Add to cart');
  },
  tooltip: 'Add to cart',
)
```

---

## 3. 🔄 StatelessWidget vs StatefulWidget

### StatelessWidget
Widget không thay đổi trạng thái trong suốt vòng đời của nó.

```dart
class MyStatelessWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  
  const MyStatelessWidget({
    Key? key,
    required this.title,
    required this.subtitle,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        leading: Icon(Icons.info),
      ),
    );
  }
}
```

### StatefulWidget
Widget có thể thay đổi trạng thái và cập nhật UI.

```dart
class MyStatefulWidget extends StatefulWidget {
  const MyStatefulWidget({Key? key}) : super(key: key);
  
  @override
  State<MyStatefulWidget> createState() => _MyStatefulWidgetState();
}

class _MyStatefulWidgetState extends State<MyStatefulWidget> {
  int _counter = 0;
  bool _isEnabled = false;
  
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Counter: $_counter'),
        Switch(
          value: _isEnabled,
          onChanged: (value) {
            setState(() {
              _isEnabled = value;
            });
          },
        ),
        ElevatedButton(
          onPressed: _isEnabled ? _incrementCounter : null,
          child: Text('Increment'),
        ),
      ],
    );
  }
}
```

### Khi nào sử dụng?
- **StatelessWidget**:
    - UI tĩnh không thay đổi
    - Hiển thị thông tin cố định
    - Performance tốt hơn

- **StatefulWidget**:
    - UI cần cập nhật theo tương tác
    - Lưu trữ dữ liệu tạm thời
    - Form inputs, animations, timers

---

## 4. 🧭 Navigation trong Flutter

### 4.1 Navigation cơ bản

#### Push - Chuyển đến màn hình mới
```dart
// Cách 1: MaterialPageRoute
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => SecondScreen(),
  ),
);

// Cách 2: Truyền dữ liệu
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => DetailScreen(
      title: 'Product Detail',
      productId: 123,
    ),
  ),
);
```

#### Pop - Quay lại màn hình trước
```dart
// Pop đơn giản
Navigator.pop(context);

// Pop với kết quả
Navigator.pop(context, 'Result data');
```

### 4.2 Named Routes

#### Định nghĩa routes trong main.dart
```dart
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        '/details': (context) => DetailsScreen(),
        '/settings': (context) => SettingsScreen(),
        '/profile': (context) => ProfileScreen(),
      },
    );
  }
}
```

#### Sử dụng named routes
```dart
// Navigate với named route
Navigator.pushNamed(context, '/details');

// Navigate với arguments
Navigator.pushNamed(
  context,
  '/details',
  arguments: {'id': 123, 'title': 'Product'},
);

// Nhận arguments trong screen
class DetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    
    return Scaffold(
      appBar: AppBar(title: Text(args['title'])),
      body: Center(
        child: Text('Product ID: ${args['id']}'),
      ),
    );
  }
}
```

### 4.3 Navigation với callback
```dart
// Screen A - Gọi Screen B và chờ kết quả
class ScreenA extends StatefulWidget {
  @override
  _ScreenAState createState() => _ScreenAState();
}

class _ScreenAState extends State<ScreenA> {
  String result = '';
  
  void _navigateAndGetResult() async {
    final selectedOption = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ScreenB()),
    );
    
    setState(() {
      result = selectedOption ?? 'No selection';
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('Selected: $result'),
            ElevatedButton(
              onPressed: _navigateAndGetResult,
              child: Text('Choose Option'),
            ),
          ],
        ),
      ),
    );
  }
}

// Screen B - Trả về kết quả
class ScreenB extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Choose Option')),
      body: Column(
        children: [
          ListTile(
            title: Text('Option 1'),
            onTap: () => Navigator.pop(context, 'Option 1'),
          ),
          ListTile(
            title: Text('Option 2'),
            onTap: () => Navigator.pop(context, 'Option 2'),
          ),
        ],
      ),
    );
  }
}
```

---

## 5. 📊 Quản lý State với setState

### Nguyên tắc sử dụng setState
```dart
class CounterApp extends StatefulWidget {
  @override
  _CounterAppState createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  // 1. Khai báo biến state
  int _counter = 0;
  String _message = 'Initial';
  List<String> _items = [];
  
  // 2. Hàm thay đổi state
  void _updateState() {
    setState(() {
      // Chỉ thay đổi state trong setState
      _counter++;
      _message = 'Counter: $_counter';
      _items.add('Item $_counter');
    });
    
    // Có thể thực hiện logic khác sau setState
    print('State updated');
  }
  
  @override
  Widget build(BuildContext context) {
    // 3. Sử dụng state trong UI
    return Column(
      children: [
        Text(_message),
        Text('Total items: ${_items.length}'),
        ElevatedButton(
          onPressed: _updateState,
          child: Text('Update'),
        ),
      ],
    );
  }
}
```

### Ví dụ thực tế: Todo List
```dart
class TodoList extends StatefulWidget {
  @override
  _TodoListState createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, dynamic>> _todos = [];
  
  void _addTodo() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _todos.add({
          'id': DateTime.now().millisecondsSinceEpoch,
          'title': _controller.text,
          'completed': false,
        });
      });
      _controller.clear();
    }
  }
  
  void _toggleTodo(int id) {
    setState(() {
      final index = _todos.indexWhere((todo) => todo['id'] == id);
      if (index != -1) {
        _todos[index]['completed'] = !_todos[index]['completed'];
      }
    });
  }
  
  void _deleteTodo(int id) {
    setState(() {
      _todos.removeWhere((todo) => todo['id'] == id);
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Todo List')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Enter todo',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTodo,
                  child: Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (context, index) {
                final todo = _todos[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: ListTile(
                    leading: Checkbox(
                      value: todo['completed'],
                      onChanged: (_) => _toggleTodo(todo['id']),
                    ),
                    title: Text(
                      todo['title'],
                      style: TextStyle(
                        decoration: todo['completed']
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteTodo(todo['id']),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

### Best Practices với setState

#### ✅ Nên làm
```dart
// 1. Gọi setState chỉ khi cần update UI
void _updateOnlyWhenNeeded() {
  if (_shouldUpdate) {
    setState(() {
      _value = newValue;
    });
  }
}

// 2. Dispose resources
@override
void dispose() {
  _controller.dispose();
  _timer?.cancel();
  super.dispose();
}

// 3. Initialize state trong initState
@override
void initState() {
  super.initState();
  _loadInitialData();
}
```

#### ❌ Không nên làm
```dart
// 1. Không gọi setState trong build
@override
Widget build(BuildContext context) {
  // WRONG!
  // setState(() {
  //   _counter++;
  // });
  
  return Text('$_counter');
}

// 2. Không gọi setState sau khi widget disposed
void _delayedUpdate() {
  Future.delayed(Duration(seconds: 5), () {
    // Check mounted trước khi setState
    if (mounted) {
      setState(() {
        _value = newValue;
      });
    }
  });
}
```

---

## 🎯 Ví dụ tổng hợp: Simple App

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Basic Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomeScreen(),
      routes: {
        '/details': (context) => DetailsScreen(),
      },
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> items = ['Item 1', 'Item 2', 'Item 3'];
  
  void _addItem() {
    setState(() {
      items.add('Item ${items.length + 1}');
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Basic UI'),
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.blue[50],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total items: ${items.length}',
                  style: TextStyle(fontSize: 18),
                ),
                ElevatedButton(
                  onPressed: _addItem,
                  child: Text('Add Item'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    leading: Icon(Icons.folder),
                    title: Text(items[index]),
                    trailing: Icon(Icons.arrow_forward),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/details',
                        arguments: items[index],
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final String item = ModalRoute.of(context)!.settings.arguments as String;
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Details'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.folder_open, size: 100, color: Colors.blue),
            SizedBox(height: 20),
            Text(
              item,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## 📖 Tài liệu tham khảo
- [Flutter Official Documentation](https://flutter.dev/docs)
- [Widget Catalog](https://flutter.dev/docs/development/ui/widgets)
- [Flutter Cookbook](https://flutter.dev/docs/cookbook)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)

## 🚀 Next Steps
1. Thực hành tạo các UI đơn giản với các Widget cơ bản
2. Xây dựng app Todo List hoàn chỉnh
3. Tìm hiểu về Responsive Design trong Flutter
4. Học về State Management nâng cao (Provider, Riverpod, Bloc)