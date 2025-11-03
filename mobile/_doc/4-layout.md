# Flutter - Giới thiệu về Layouts

## Tổng quan

Trong Flutter, **"Everything is widget"** (Mọi thứ đều là widget) - đây là khái niệm cốt lõi. Flutter tích hợp chức năng
bố cục giao diện người dùng trực tiếp vào các widget. Flutter cung cấp nhiều widget được thiết kế đặc biệt
như `Container`, `Center`, `Align`, v.v., chỉ dành riêng cho mục đích bố trí giao diện người dùng.

## Phân loại Layout Widgets

Layout widgets được chia thành hai nhóm chính dựa trên số lượng child widget:

### 1. Single Child Widgets

Widget hỗ trợ một widget con duy nhất

### 2. Multiple Child Widgets

Widget hỗ trợ nhiều widget con

## Single Child Widgets

Trong nhóm này, mỗi widget chỉ có một widget con và có chức năng layout đặc biệt.

### Các widget phổ biến:

#### **Container**

- Widget đa năng với khả năng căn chỉnh, padding, border và margin
- Cung cấp tính năng styling phong phú
- Linh hoạt trong việc đặt vị trí widget con

#### **Center**

- Căn giữa widget con so với widget cha
- Đơn giản và dễ sử dụng

#### **Padding**

- Sắp xếp widget con với padding xác định
- Sử dụng class `EdgeInsets` để thiết lập padding

#### **Align**

- Căn chỉnh widget con trong chính nó
- Sử dụng `FractionalOffset` để xác định vị trí:
    - `FractionalOffset(1.0, 0.0)` - góc trên bên phải
    - `FractionalOffset(0.0, 1.0)` - góc dưới bên trái
    - `FractionalOffset(0.2, 0.6)` - vị trí tùy chỉnh

#### Các widget khác:

- **FittedBox** - Scale và định vị widget con theo fit xác định
- **AspectRatio** - Điều chỉnh kích thước theo tỷ lệ khung hình
- **ConstrainedBox** - Áp dụng ràng buộc kích thước
- **Baseline** - Căn chỉnh theo baseline
- **FractionallySizedBox** - Kích thước theo tỷ lệ phần trăm
- **IntrinsicHeight/IntrinsicWidth** - Kích thước nội tại
- **LimitedBox** - Giới hạn kích thước
- **OffStage** - Ẩn widget khỏi màn hình
- **OverflowBox** - Cho phép widget con vượt giới hạn
- **SizedBox** - Box với kích thước cố định
- **Transform** - Biến đổi hình học
- **CustomSingleChildLayout** - Layout tùy chỉnh

### Ví dụ: Tạo Button tùy chỉnh

```dart
class MyButton extends StatelessWidget {
  MyButton({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(width: 1.0, color: Color(0xFFFFFFFFFF)),
          left: BorderSide(width: 1.0, color: Color(0xFFFFFFFFFF)),
          right: BorderSide(width: 1.0, color: Color(0xFFFF000000)),
          bottom: BorderSide(width: 1.0, color: Color(0xFFFF000000)),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 2.0),
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(width: 1.0, color: Color(0xFFFFDFDFDF)),
            left: BorderSide(width: 1.0, color: Color(0xFFFFDFDFDF)),
            right: BorderSide(width: 1.0, color: Color(0xFFFF7F7F7F)),
            bottom: BorderSide(width: 1.0, color: Color(0xFFFF7F7F7F)),
          ),
          color: Colors.grey,
        ),
        child: const Text(
            'OK',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black)
        ),
      ),
    );
  }
}
```

## Multiple Child Widgets

Các widget trong nhóm này có thể chứa nhiều widget con với layout độc đáo cho từng widget.

### Các widget chính:

#### **Row**

- Sắp xếp các widget con theo chiều ngang
- Sử dụng `mainAxisAlignment` và `crossAxisAlignment` để điều chỉnh

#### **Column**

- Sắp xếp các widget con theo chiều dọc
- Tương tự Row nhưng theo hướng dọc

#### **ListView**

- Hiển thị danh sách có thể cuộn
- Phù hợp cho danh sách dài

#### **GridView**

- Hiển thị dạng lưới (gallery)
- Tùy chỉnh số cột và khoảng cách

#### **Expanded**

- Mở rộng widget con để chiếm không gian tối đa
- Thường dùng trong Row và Column

#### Các widget khác:

- **Table** - Widget dạng bảng
- **Flow** - Layout dạng flow
- **Stack** - Xếp chồng các widget

## Ví dụ ứng dụng: Product Layout

### 1. Tạo ProductBox Widget

```dart
class ProductBox extends StatelessWidget {
  ProductBox({Key key, this.name, this.description, this.price, this.image})
      : super(key: key);

  final String name;
  final String description;
  final int price;
  final String image;

  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(2),
        height: 120,
        child: Card(
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  Image.asset("assets/appimages/" + image),
                  Expanded(
                      child: Container(
                          padding: EdgeInsets.all(5),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Text(
                                  this.name,
                                  style: TextStyle(fontWeight: FontWeight.bold)
                              ),
                              Text(this.description),
                              Text("Price: " + this.price.toString()),
                            ],
                          )
                      )
                  )
                ]
            )
        )
    );
  }
}
```

### 2. Cấu trúc widget hierarchy

```
Container
  └── Card
      └── Row
          ├── Image
          └── Expanded
              └── Container
                  └── Column
                      ├── Text (name)
                      ├── Text (description)
                      └── Text (price)
```

### 3. Sử dụng trong MyHomePage

```dart
class MyHomePage extends StatelessWidget {
  MyHomePage({Key key, this.title}) : super(key: key);
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Product Listing")),
        body: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(2.0, 10.0, 2.0, 10.0),
          children: <Widget>[
            ProductBox(
                name: "iPhone",
                description: "iPhone is the stylist phone ever",
                price: 1000,
                image: "iphone.png"
            ),
            ProductBox(
                name: "Pixel",
                description: "Pixel is the most featureful phone ever",
                price: 800,
                image: "pixel.png"
            ),
            ProductBox(
                name: "Laptop",
                description: "Laptop is most productive development tool",
                price: 2000,
                image: "laptop.png"
            ),
            // Thêm các sản phẩm khác...
          ],
        )
    );
  }
}
```

### 4. Cấu hình assets trong pubspec.yaml

```yaml
assets:
  - assets/appimages/floppy.png
  - assets/appimages/iphone.png
  - assets/appimages/laptop.png
  - assets/appimages/pendrive.png
  - assets/appimages/pixel.png
  - assets/appimages/tablet.png
```

## Best Practices

1. **Chọn widget phù hợp**:
    - Dùng Row/Column cho layout đơn giản
    - Dùng Stack khi cần xếp chồng
    - Dùng ListView cho danh sách dài

2. **Sử dụng Expanded/Flexible**:
    - Tránh overflow bằng cách wrap với Expanded
    - Flexible cho phép điều chỉnh linh hoạt hơn

3. **Padding và Margin**:
    - Dùng Padding widget hoặc Container với padding property
    - EdgeInsets.all() cho padding đều
    - EdgeInsets.symmetric() cho padding đối xứng
    - EdgeInsets.only() cho padding tùy chỉnh

4. **Performance**:
    - Sử dụng const constructor khi có thể
    - ListView.builder cho danh sách dài
    - Tránh rebuild không cần thiết

## Kết luận

Flutter Layouts cung cấp hệ thống widget mạnh mẽ và linh hoạt để xây dựng giao diện người dùng. Bằng cách kết hợp single
child và multiple child widgets, bạn có thể tạo ra bất kỳ layout phức tạp nào. Quan trọng là hiểu rõ đặc điểm của từng
widget để chọn lựa và sử dụng hiệu quả trong ứng dụng của mình.