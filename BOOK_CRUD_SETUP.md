# Hướng dẫn Setup Book CRUD

## Tổng quan

Đã tạo thành công hệ thống CRUD cho Book với các tính năng sau:
- ✅ Danh sách sách với phân trang và tìm kiếm
- ✅ Xem chi tiết sách
- ✅ Thêm sách mới
- ✅ Chỉnh sửa sách
- ✅ Xóa sách

## Cấu trúc code đã tạo

### 1. Models (Data Layer)
```
mobile/lib/data/models/book/
├── book_model.dart                 # Model chính cho Book
├── book_list_response.dart         # Response cho danh sách sách (có pagination)
└── book_create_update_dto.dart     # DTO cho create/update
```

### 2. Service Layer (API)
```
mobile/lib/data/datasources/remote/
└── book_service.dart               # Retrofit service cho Book API
```

### 3. Repository Layer
```
mobile/lib/data/repositories/
└── book_repository.dart            # Repository xử lý logic data
```

### 4. Providers
```
mobile/lib/data/provider/
└── book_service_provider.dart      # Riverpod providers
```

### 5. State Management (Notifiers)
```
mobile/lib/presentation/notifiers/
└── book_notifier.dart              # Riverpod notifiers:
                                    #   - BookList: Quản lý danh sách
                                    #   - BookDetail: Quản lý chi tiết
                                    #   - BookForm: Quản lý create/update/delete
```

### 6. UI Screens
```
mobile/lib/presentation/screens/books/
├── book_list_screen.dart           # Màn hình danh sách
├── book_detail_screen.dart         # Màn hình chi tiết
└── book_form_screen.dart           # Màn hình thêm/sửa
```

### 7. Routing
Đã cập nhật `mobile/lib/router/app_router.dart` với các routes:
- `/books` - Danh sách sách
- `/books/create` - Tạo sách mới
- `/books/:id` - Chi tiết sách
- `/books/:id/edit` - Chỉnh sửa sách

### 8. Home Screen
Đã cập nhật `mobile/lib/presentation/screens/home_screen.dart` với button "Quản lý sách"

## Các bước để chạy

### 1. Generate code (BẮT BUỘC)

Chạy lệnh sau để generate code cho Retrofit, Riverpod và JSON serialization:

```bash
cd /home/user/flutter-book-stored/mobile
flutter pub run build_runner build --delete-conflicting-outputs
```

Hoặc nếu muốn watch mode (tự động generate khi có thay đổi):

```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

### 2. Cấu hình API endpoint

Đảm bảo backend API có các endpoints sau:

```
GET    /api/books?page=1&per_page=10&search=query
GET    /api/books/{id}
POST   /api/books
PUT    /api/books/{id}
DELETE /api/books/{id}
```

### 3. API Response Format

API cần trả về format theo `BaseResponse`:

```json
{
  "success": true,
  "message": "Success",
  "data": {
    // Book data hoặc BookListResponse
  }
}
```

BookListResponse format:
```json
{
  "data": [
    {
      "id": 1,
      "title": "Book Title",
      "author": "Author Name",
      "description": "Description",
      "publisher": "Publisher",
      "published_date": "2024-01-01",
      "isbn": "1234567890",
      "pages": 300,
      "language": "Vietnamese",
      "price": 100000,
      "cover_image": "https://example.com/image.jpg",
      "stock": 50,
      "created_at": "2024-01-01T00:00:00Z",
      "updated_at": "2024-01-01T00:00:00Z"
    }
  ],
  "meta": {
    "total": 100,
    "per_page": 10,
    "current_page": 1,
    "last_page": 10
  }
}
```

### 4. Chạy app

```bash
flutter run
```

## Tính năng chi tiết

### BookListScreen
- Hiển thị danh sách sách với pagination
- Tìm kiếm sách theo tên
- Pull to refresh
- Infinite scroll (load more khi scroll đến cuối)
- Navigate đến chi tiết khi tap vào item
- Button thêm sách mới ở AppBar

### BookDetailScreen
- Hiển thị đầy đủ thông tin sách
- Button edit ở AppBar
- Button delete ở AppBar với confirm dialog
- Pull to refresh
- Hiển thị cover image (nếu có)

### BookFormScreen
- Form validation
- Hỗ trợ cả Create và Update
- Auto-fill data khi edit
- Các trường:
  - Tên sách * (required)
  - Tác giả
  - Mô tả (textarea)
  - Nhà xuất bản
  - Ngày xuất bản (format: YYYY-MM-DD)
  - ISBN
  - Số trang (number)
  - Ngôn ngữ
  - Giá (number)
  - URL ảnh bìa
  - Tồn kho (number)

## Lưu ý

1. Đảm bảo chạy `build_runner` trước khi build app
2. Kiểm tra API endpoints có đúng format không
3. Kiểm tra authentication token được inject đúng cách qua `AuthInterceptor`
4. Tất cả các notifiers đã được setup để tự động refresh data sau khi create/update/delete

## Kiến trúc

Project sử dụng Clean Architecture với các layer:
- **Presentation Layer**: Screens, Widgets, Notifiers
- **Domain Layer**: Use cases (merged vào Repository trong project này)
- **Data Layer**: Models, Services, Repositories

State management: **Riverpod** với annotation-based approach
Navigation: **GoRouter**
Networking: **Dio + Retrofit**
JSON Serialization: **json_serializable**

## Troubleshooting

### Lỗi: "part 'xxx.g.dart' not found"
→ Chạy `flutter pub run build_runner build --delete-conflicting-outputs`

### Lỗi API không trả về đúng format
→ Kiểm tra response format có theo `BaseResponse` không

### Lỗi pagination không hoạt động
→ Kiểm tra API có trả về đúng `meta` object không

### Lỗi image không load
→ Kiểm tra URL image có hợp lệ không, đã có error handler hiển thị placeholder icon
