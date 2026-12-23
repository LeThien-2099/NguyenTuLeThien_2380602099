import 'package:baithigiuaky/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  void setDesktopSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(1280, 1024);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('Login page shows lecturer-only portal and navigates to workspace', (
    tester,
  ) async {
    setDesktopSize(tester);

    await tester.pumpWidget(const EduExamApp());

    expect(find.text('Đăng nhập Giảng viên'), findsOneWidget);
    expect(find.text('Cổng Giảng viên'), findsOneWidget);
    expect(find.text('Sinh viên'), findsNothing);
    expect(find.text('Quên mật khẩu?'), findsOneWidget);
    expect(find.text('Đăng ký tài khoản mới'), findsOneWidget);
    expect(find.text('tuan.nm@hust.edu.vn'), findsOneWidget);

    await tester.tap(find.text('Đăng nhập vào hệ thống'));
    await tester.pumpAndSettle();

    expect(find.text('Import đề thi từ file Word'), findsOneWidget);
    expect(find.text('1. Tải lên tài liệu đề thi (.docx)'), findsOneWidget);
    expect(find.text('2. Cấu hình hoán vị & Lưu vào CSDL'), findsOneWidget);
    expect(find.text('Học kỳ I · 2026–2027'), findsOneWidget);
  });

  testWidgets('Register page opens from login for lecturer account', (
    tester,
  ) async {
    setDesktopSize(tester);

    await tester.pumpWidget(const EduExamApp());
    await tester.tap(find.text('Đăng ký tài khoản mới'));
    await tester.pumpAndSettle();

    expect(find.text('Đăng ký tài khoản Giảng viên'), findsOneWidget);
    expect(find.text('Mã giảng viên'), findsOneWidget);
    expect(find.text('Sinh viên'), findsNothing);

    await tester.tap(find.text('Đăng nhập ngay'));
    await tester.pumpAndSettle();
    expect(find.text('Đăng nhập Giảng viên'), findsOneWidget);
  });

  testWidgets('Import page switches validation mode and saves to review page', (
    tester,
  ) async {
    setDesktopSize(tester);

    await tester.pumpWidget(const MaterialApp(home: LecturerShell()));

    expect(find.text('4 lỗi định dạng'), findsOneWidget);
    expect(find.text('Mẫu file hợp lệ'), findsOneWidget);
    expect(find.text('Import đề thi (.docx)'), findsOneWidget);

    final saveButtonBefore = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Lưu đề thi vào CSDL'),
    );
    expect(saveButtonBefore.onPressed, isNull);

    await tester.tap(find.text('Mẫu file hợp lệ'));
    await tester.pump();

    expect(find.text('Reading_v10.docx'), findsOneWidget);
    expect(find.text('Hợp lệ · 100 câu'), findsOneWidget);
    expect(
      find.text(
        'Kiểm tra định dạng hợp lệ — 100/100 câu hỏi đạt chuẩn (Reading v10.docx)',
      ),
      findsOneWidget,
    );

    final saveButtonAfter = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Lưu đề thi vào CSDL'),
    );
    expect(saveButtonAfter.onPressed, isNotNull);

    await tester.ensureVisible(find.text('Lưu đề thi vào CSDL'));
    await tester.tap(find.text('Lưu đề thi vào CSDL'));
    await tester.pumpAndSettle();

    expect(find.text('Xem trước & Chỉnh sửa đề thi'), findsOneWidget);
    expect(find.text('TOEIC-READ-V10'), findsOneWidget);
    expect(find.text('Câu 101'), findsOneWidget);
    expect(find.text('Câu 131'), findsOneWidget);
    expect(find.text('Câu 147'), findsOneWidget);
  });

  testWidgets('Review page supports TOEIC filters, spelling fix, modes, and publish toggle', (
    tester,
  ) async {
    setDesktopSize(tester);

    await tester.pumpWidget(
      const MaterialApp(home: LecturerShell(initialIndex: 1)),
    );

    expect(find.text('Bản nháp · Chưa xuất bản'), findsOneWidget);
    expect(find.text('Đã nhập từ Reading v10.docx'), findsOneWidget);
    expect(find.text('Rà soát lỗi chính tả (2)'), findsOneWidget);
    expect(find.text('PART 5'), findsOneWidget);
    expect(find.text('PART 6'), findsOneWidget);
    expect(find.text('PART 7'), findsOneWidget);

    await tester.ensureVisible(find.text('Sửa "avariety" → "a variety"'));
    await tester.tap(find.text('Sửa "avariety" → "a variety"'));
    await tester.pump();
    expect(find.text('Rà soát lỗi chính tả (1)'), findsOneWidget);
    expect(find.text('Đã sửa chính tả'), findsOneWidget);

    // Answer key mode updates correct answer
    expect(find.text('Đáp án đúng: B'), findsNWidgets(3));
    await tester.ensureVisible(find.text('yourself'));
    await tester.tap(find.text('yourself'));
    await tester.pump();
    expect(find.text('Đáp án đúng: C'), findsNWidgets(3));

    // Switch to quiz test mode and verify feedback
    await tester.ensureVisible(find.text('Thử nghiệm Đúng/Sai'));
    await tester.tap(find.text('Thử nghiệm Đúng/Sai'));
    await tester.pump();
    expect(
      find.text('Chế độ hiện tại: Thử nghiệm chấm Đúng/Sai'),
      findsOneWidget,
    );
    await tester.ensureVisible(find.text('yourself'));
    await tester.tap(find.text('yourself'));
    await tester.pump();
    expect(
      find.text('Chính xác! Đáp án C là đáp án đúng.'),
      findsOneWidget,
    );

    // Filter Part 7
    await tester.ensureVisible(find.text('Part 7'));
    await tester.tap(find.text('Part 7'));
    await tester.pump();
    expect(find.text('Câu 101'), findsNothing);
    expect(find.text('Câu 147'), findsOneWidget);
    expect(find.text('Câu 148'), findsOneWidget);

    // Publish toggle
    await tester.ensureVisible(find.text('Xuất bản & Cho phép thi'));
    await tester.tap(find.text('Xuất bản & Cho phép thi'));
    await tester.pump();
    expect(find.text('Đã xuất bản · Đang mở thi'), findsOneWidget);
    expect(find.text('Đang cho phép thi'), findsOneWidget);
  });

  testWidgets('Stats page displays 4 exams and top 10 missed questions', (
    tester,
  ) async {
    setDesktopSize(tester);

    await tester.pumpWidget(
      const MaterialApp(home: LecturerShell(initialIndex: 2)),
    );

    expect(
      find.text('Thống kê & Phân tích kết quả sau khi thi'),
      findsOneWidget,
    );
    expect(find.text('1,084'), findsOneWidget);
    expect(find.text('7.28'), findsOneWidget);
    expect(find.text('82.6%'), findsOneWidget);
    expect(find.text('SE102-KT1'), findsWidgets);
    expect(
      find.text('Top 10 câu hỏi nhiều sinh viên làm sai nhất'),
      findsOneWidget,
    );
    expect(find.text('#01'), findsOneWidget);
    expect(find.text('#10'), findsOneWidget);
  });
}
