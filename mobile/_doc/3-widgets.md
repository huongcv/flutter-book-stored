# Flutter - Introduction to Widgets

Như chúng ta đã học trong chương trước, widgets là tất cả mọi thứ trong Flutter framework. Chúng ta đã học cách tạo widgets mới trong các chương trước.

Trong chương này, hãy cùng tìm hiểu khái niệm thực sự đằng sau việc tạo widgets và các loại widgets khác nhau có sẵn trong Flutter framework.

## Ví dụ MyHomePage Widget

Hãy kiểm tra widget MyHomePage của ứng dụng Hello World. Code như sau:

```dart
class MyHomePage extends StatelessWidget {
    MyHomePage({Key key, this.title}) : super(key: key);
    
    final String title;
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title: Text(this.title)),
            body: Center(child: Text('Hello World')),
        );
    }
}
```

Ở đây, chúng ta đã tạo một widget mới bằng cách extend `StatelessWidget`.

**Lưu ý:** StatelessWidget chỉ yêu cầu một phương thức duy nhất `build` được implement trong class dẫn xuất của nó. Phương thức `build` nhận môi trường context cần thiết để xây dựng widgets thông qua tham số `BuildContext` và trả về widget mà nó xây dựng.

Trong code:
- Chúng ta sử dụng `title` làm một trong những tham số của constructor
- Sử dụng `Key` làm tham số khác
- `title` được sử dụng để hiển thị tiêu đề
- `Key` được sử dụng để xác định widget trong môi trường build

Phương thức build gọi các phương thức build của Scaffold, AppBar, Center và Text để xây dựng giao diện người dùng.

## Widget Build Visualization

Trong Flutter, widgets có thể được nhóm thành nhiều danh mục dựa trên tính năng của chúng:

1. **Platform specific widgets**
2. **Layout widgets**
3. **State maintenance widgets**
4. **Platform independent / basic widgets**

## Platform Specific Widgets

Flutter có widgets dành riêng cho từng nền tảng - Android hoặc iOS.

### Material Widgets (Android)

Widgets Android được thiết kế theo hướng dẫn Material Design của Android OS. Một số Material widgets phổ biến:

- Scaffold
- AppBar
- BottomNavigationBar
- TabBar
- TabBarView
- ListTile
- RaisedButton
- FloatingActionButton
- FlatButton
- IconButton
- DropdownButton
- PopupMenuButton
- ButtonBar
- TextField
- Checkbox
- Radio
- Switch
- Slider
- Date & Time Pickers
- SimpleDialog
- AlertDialog

### Cupertino Widgets (iOS)

Widgets iOS được thiết kế theo Human Interface Guidelines của Apple. Một số Cupertino widgets phổ biến:

- CupertinoButton
- CupertinoPicker
- CupertinoDatePicker
- CupertinoTimerPicker
- CupertinoNavigationBar
- CupertinoTabBar
- CupertinoTabScaffold
- CupertinoTabView
- CupertinoTextField
- CupertinoDialog
- CupertinoDialogAction
- CupertinoFullscreenDialogTransition
- CupertinoPageScaffold
- CupertinoPageTransition
- CupertinoActionSheet
- CupertinoActivityIndicator
- CupertinoAlertDialog
- CupertinoPopupSurface
- CupertinoSlider

## Layout Widgets

Trong Flutter, một widget có thể được tạo bằng cách kết hợp một hoặc nhiều widgets. Flutter cung cấp nhiều widgets với tính năng layout. Ví dụ: widget con có thể được căn giữa bằng widget Center.

Một số layout widgets phổ biến:

- **Container** - Hộp chữ nhật được trang trí bằng BoxDecoration với background, border và shadow
- **Center** - Căn giữa widget con
- **Row** - Sắp xếp các widget con theo hướng ngang
- **Column** - Sắp xếp các widget con theo hướng dọc
- **Stack** - Sắp xếp các widget chồng lên nhau

## State Maintenance Widgets

Trong Flutter, tất cả widgets đều được dẫn xuất từ `StatelessWidget` hoặc `StatefulWidget`.

- Widget dẫn xuất từ `StatelessWidget` không có thông tin state nhưng có thể chứa widget dẫn xuất từ `StatefulWidget`
- Tính động của ứng dụng thông qua hành vi tương tác của widgets và state thay đổi trong quá trình tương tác

## Platform Independent / Basic Widgets

Flutter cung cấp nhiều basic widgets để tạo giao diện người dùng đơn giản và phức tạp theo cách độc lập với nền tảng.

### Text Widget

Text widget được sử dụng để hiển thị một chuỗi văn bản. Style có thể được thiết lập bằng thuộc tính `style` và class `TextStyle`.

```dart
Text('Hello World!', style: TextStyle(fontWeight: FontWeight.bold))
```

Text widget có constructor đặc biệt `Text.rich` để chỉ định chuỗi với nhiều style khác nhau:

```dart
Text.rich(
    TextSpan(
        children: <TextSpan>[
            TextSpan(text: "Hello ", style: TextStyle(fontStyle: FontStyle.italic)),
            TextSpan(text: "World", style: TextStyle(fontWeight: FontWeight.bold)),
        ],
    ),
)
```

**Các thuộc tính quan trọng của Text widget:**

- `maxLines` (int) - Số dòng tối đa để hiển thị
- `overflow` (TextOverflow) - Chỉ định cách xử lý overflow
- `style` (TextStyle) - Chỉ định style của chuỗi
- `textAlign` (TextAlign) - Căn chỉnh văn bản (right, left, justify, v.v.)
- `textDirection` (TextDirection) - Hướng văn bản (left-to-right hoặc right-to-left)

### Image Widget

Image widget được sử dụng để hiển thị hình ảnh trong ứng dụng. Image widget cung cấp các constructor khác nhau:

- `Image` - Generic image loader sử dụng ImageProvider
- `Image.asset` - Load hình ảnh từ assets của Flutter project
- `Image.file` - Load hình ảnh từ system folder
- `Image.memory` - Load hình ảnh từ memory
- `Image.network` - Load hình ảnh từ network

**Cách load hình ảnh từ assets:**

1. Tạo folder `assets` trong project folder và đặt hình ảnh vào đó

2. Chỉ định assets trong `pubspec.yaml`:
```yaml
flutter:
  assets:
    - assets/smiley.png
```

3. Load và hiển thị hình ảnh:
```dart
Image.asset('assets/smiley.png')
```

**Ví dụ hoàn chỉnh:**

```dart
class MyHomePage extends StatelessWidget {
    MyHomePage({Key key, this.title}) : super(key: key);
    
    final String title;
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: Text(this.title),
            ),
            body: Center(
                child: Image.asset("assets/smiley.png")
            ),
        );
    }
}
```

**Các thuộc tính quan trọng của Image widget:**

- `image` (ImageProvider) - Hình ảnh thực tế cần load
- `width` (double) - Chiều rộng của hình ảnh
- `height` (double) - Chiều cao của hình ảnh
- `alignment` (AlignmentGeometry) - Cách căn chỉnh hình ảnh trong bounds của nó

### Icon Widget

Icon widget được sử dụng để hiển thị glyph từ font được mô tả trong class IconData.

Code để load icon email đơn giản:

```dart
Icon(Icons.email)
```

**Ví dụ hoàn chỉnh:**

```dart
class MyHomePage extends StatelessWidget {
    MyHomePage({Key key, this.title}) : super(key: key);
    
    final String title;
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title: Text(this.title)),
            body: Center(
                child: Icon(Icons.email)
            ),
        );
    }
}
```

## Tổng kết

Widgets là thành phần cốt lõi của Flutter framework. Hiểu rõ các loại widgets khác nhau và cách sử dụng chúng sẽ giúp bạn xây dựng ứng dụng Flutter hiệu quả hơn. Từ widgets cơ bản như Text, Image, Icon đến widgets phức tạp hơn như layout widgets và platform-specific widgets, Flutter cung cấp một bộ công cụ đầy đủ để tạo ra giao diện người dùng đẹp mắt và hiệu quả.