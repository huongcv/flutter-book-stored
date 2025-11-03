Chạy code generator

Tạo file .g.dart tương ứng bằng lệnh:

```bash
pub run build_runner build
```

Nếu bạn muốn nó tự theo dõi và build lại khi code thay đổi:



```bash
pub run build_runner watch
```

```bash
dart run build_runner build --delete-conflicting-outputs
```


```bash
flutter build appbundle --dart-define=ENV=prod
```