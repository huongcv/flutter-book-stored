# Hướng dẫn Lệnh Cơ Bản

## Khởi động và Kết nối

### Start API Host

Sử dụng ngrok để expose localhost API:

```bash
ngrok http https://localhost:44348
```

### Connect Mobile Device

Kết nối thiết bị Android qua ADB:

```bash
adb connect 192.168.5.11:40273
```

## Lệnh Flutter Cơ Bản

### Quản lý Dependencies

#### Thêm Package

Sử dụng lệnh `flutter pub add` (khuyến nghị):

```bash
flutter pub add dio
```

#### Thêm Dev Dependencies

Thêm thư viện cho môi trường development:

```bash
flutter pub add --dev build_runner
```

### Cập nhật Package

#### Kiểm tra Package Outdated

Hiển thị danh sách các package có phiên bản mới:

```bash
flutter pub outdated
```

#### Nâng cấp Tất cả Package

Tự động nâng cấp tất cả package lên phiên bản major mới nhất:

```bash
flutter pub upgrade --major-versions
```

#### Nâng cấp Package Cụ thể

Nếu chỉ muốn cập nhật một package cụ thể:

```bash
flutter pub upgrade form_builder_validators
```

### Maintenance và Troubleshooting

#### Clean và Rebuild

Làm sạch cache và rebuild project:

```bash
flutter clean
flutter pub get
```

## Tips Sử dụng

- **Cloudflare Tunnel**: Giúp expose localhost API ra internet một cách an toàn
- **ADB Connect**: Đảm bảo thiết bị và máy tính cùng mạng WiFi
- **Flutter Clean**: Nên chạy khi gặp lỗi build hoặc dependency conflicts
- **Major Versions Upgrade**: Cẩn thận khi upgrade major versions vì có thể có breaking changes

## Lưu ý

- Luôn kiểm tra changelog của package trước khi upgrade major version
- Backup code trước khi thực hiện upgrade major versions
- Sử dụng `flutter doctor` để kiểm tra môi trường Flutter
  A new Flutter project.

## Getting Started
- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

```
lib/
├── config/                 # Cấu hình toàn cục (API base URL, theme, routes, constants)
├── core/                   # Thành phần lõi (helpers, extensions, utilities, base classes)
├── data/                   # Lớp truy xuất dữ liệu (API, database, models, repositories)
│   ├── models/
│   ├── datasources/
│   │   ├── remote/
│   │   └── local/
│   └── repositories/
├── domain/                 # (Tùy chọn) chứa logic nghiệp vụ (use cases, entities)
├── presentation/           # Mọi thứ liên quan đến UI
│   ├── screens/
│   │   ├── login/
│   │   │   ├── login_screen.dart
│   │   │   ├── login_controller.dart
│   │   │   └── login_state.dart
│   │   ├── home/
│   │   └── ...
│   ├── widgets/            # Các widget tái sử dụng
│   ├── styles/             # Colors, text styles, theme
│   └── routes/             # Định nghĩa route
├── services/               # Dịch vụ dùng chung (network, storage, auth, notification)
├── di/                     # Dependency Injection (GetIt, Riverpod, etc.)
├── main.dart               # Entry point
└── app.dart                # Khởi tạo app (MaterialApp, routes, theme)
```