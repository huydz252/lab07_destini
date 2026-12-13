# Lab 7: Destini

## Nội dung đã thực hiện

Class Story và StoryBrain với nextStory1/nextStory2; 6 đoạn truyện, 3 kết thúc; Visibility ẩn lựa chọn thứ hai tại kết thúc; Bắt đầu lại; hình nền images/background.png.

## Chạy ứng dụng

Yêu cầu Flutter stable (Dart >= 3.10). Mở terminal ngay trong thư mục này:

```powershell
flutter pub get
flutter run -d chrome
```

Android: mở emulator hoặc nối điện thoại và bật USB debugging, chạy `flutter devices`, sau đó:

```powershell
flutter run -d <device_id>
```

```powershell
flutter analyze
flutter build web
flutter build apk --debug
```

Mã nguồn chính: `lib/`. Cấu hình dependency và assets: `pubspec.yaml`. Đây là một dự án Flutter độc lập, không phụ thuộc các lab khác.

## Kiểm thử

```powershell
flutter test
```

## Tài nguyên

Các hình hình học/âm thanh được tạo cục bộ cho bài thực hành; không tải từ mạng lúc chạy. Có thể thay bằng tài nguyên riêng nếu giữ tên file và khai báo pubspec.
