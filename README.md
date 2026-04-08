# 🍲 Vietnamese Food - Trợ Lý Bữa Cơm Gia Đình

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)](https://firebase.google.com)
[![iOS](https://img.shields.io/badge/iOS-SwiftUI-000000?style=for-the-badge&logo=apple&logoColor=white)](https://developer.apple.com/xcode/swiftui/)
[![Android](https://img.shields.io/badge/Android-Kotlin-7fbb00?style=for-the-badge&logo=android&logoColor=white)](https://kotlinlang.org/)

Ứng dụng giúp gia đình người Việt lập kế hoạch bữa ăn thông minh, kết hợp giữa truyền thống và công nghệ hiện đại.

## ✨ Tính Năng Nổi Bật

### 📱 Smart Home Screen Widget (iOS & Android)

Widget tích hợp sâu vào hệ điều hành, cung cấp thông tin hữu ích ngay tại màn hình ngoài:

- **Lịch Âm Dương**: Tự động tính toán ngày âm lịch theo văn hóa Việt Nam.
- **Thời Tiết Thời Gian Thực**: Tự động lấy vị trí GPS và cập nhật nhiệt độ qua Open-Meteo API.
- **Địa Điểm**: Nhận diện tên thành phố/vùng miền dựa trên tọa độ.

### 🍱 Kế Hoạch Bữa Ăn Thông Minh

- Gợi ý món ăn theo sở thích gia đình.
- Tích hợp các món ăn theo mùa và lễ tết truyền thống Việt Nam.
- **AI-Powered**: Sử dụng AI để tối ưu hóa thực đơn dinh dưỡng.

### 🔐 Quản Lý Gia Đình

- Đăng nhập an toàn qua Firebase.
- Quản lý thành viên và khẩu vị cá nhân.

## 🛠 Tech Stack

- **Framework**: Flutter
- **Backend**: Firebase (Authentication, Firestore)
- **Native Implementation**:
  - **SwiftUI**: Phát triển Widget cho iOS.
  - **Kotlin (AppWidget)**: Phát triển Widget cho Android.
- **Key Packages**:
  - `home_widget`: Cầu nối dữ liệu giữa Flutter và Native.
  - `lunar`: Tính toán lịch âm.
  - `geolocator` & `geocoding`: Xử lý vị trí và địa chỉ.
  - `http`: Giao tiếp API thời tiết.

## 🚀 Getting Started

1. **Clone project**:

   ```bash
   git clone https://github.com/nguyenhuybach2001/vietnamese_food.git
   ```

2. **Setup Firebase**:

   - Đảm bảo bạn có file `google-services.json` (Android) và `GoogleService-Info.plist` (iOS).

3. **Install dependencies**:

   ```bash
   flutter pub get
   ```

4. **Run development**:

   ```bash
   flutter run
   ```

## 🏗 Project Structure

- `lib/ui`: Giao diện người dùng (Home, Family, etc.)
- `lib/services`: Xử lý logic nghiệp vụ (Auth, Widget Service)
- `lib/models`: Cấu trúc dữ liệu
- `ios/VietnameseFoodWidget`: Mã nguồn Widget SwiftUI
- `android/app/src/main/kotlin/.../VietnameseFoodWidgetProvider`: Mã nguồn Widget Android

---

Developed with ❤️ for Vietnamese Families.
