# Luyện Thi THPT — Ứng dụng Sinh viên (Tách riêng)

Dự án Flutter độc lập dành riêng cho **sinh viên / thí sinh**, được thiết kế theo bộ giao diện `Luyện Thi THPT` (Tonal Minimalism — giấy ngà ấm `#FAF9F5` và xanh rừng sâu `#00452A`), tách biệt hoàn toàn với cổng Giảng viên ở thư mục gốc.

## Cấu trúc mã nguồn

- `lib/main.dart` — Điểm khởi chạy `StudentExamApp`
- `lib/theme/app_theme.dart` — Bảng màu, bo góc, spacing, helper định dạng điểm & đồng hồ `tabularFigures`
- `lib/models/student_exam.dart` — Model đề thi, câu hỏi, đoạn văn đọc hiểu, bài nộp, chấm điểm tự động và hàm `StudentExam.fromLecturerJson(...)` tương thích với JSON đề thi của cổng Giảng viên
- `lib/data/sample_exams.dart` — 5 đề thi mẫu (TOEIC Reading v10 đầy đủ 16 câu Part 5/6/7 kèm đoạn văn, Toán 01, Vật lý 102, Hóa học 03, Tiếng Anh 2026)
- `lib/services/student_exam_storage.dart` — Lưu nháp tự động, kết quả bài nộp gần nhất và điểm mới nhất bằng `shared_preferences`
- `lib/screens/exam_list_page.dart` — Màn hình **Danh sách đề thi** với bộ lọc môn học
- `lib/screens/exam_taking_page.dart` — Màn hình **Làm bài thi** với đồng hồ đếm ngược, cảnh báo sắp hết giờ (≤ 5 phút), tự khóa & tự nộp khi hết giờ, dải số câu, bảng câu hỏi dạng bottom sheet, chọn/hủy lựa chọn đáp án và hộp thoại xác nhận nộp bài
- `lib/screens/exam_result_page.dart` — Màn hình **Kết quả bài thi** với điểm thang 10, thống kê Đúng / Sai / Bỏ qua và lọc so khớp đáp án
- `test/widget_test.dart` — Widget test kiểm tra toàn bộ luồng sinh viên

## Cách chạy

```bash
cd student_app
flutter pub get
# Nếu muốn chạy trên web / android / windows, tạo thư mục platform:
flutter create . --platforms=web,android,windows
flutter run
```

Chạy kiểm tra tĩnh và widget test:

```bash
flutter analyze
flutter test
```
