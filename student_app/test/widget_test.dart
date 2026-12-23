import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:student_exam_app/data/sample_exams.dart';
import 'package:student_exam_app/main.dart';
import 'package:student_exam_app/screens/exam_taking_page.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  void setMobileSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('Exam list shows 5 exams and filters by subject', (tester) async {
    setMobileSize(tester);

    await tester.pumpWidget(const StudentExamApp());
    await tester.pumpAndSettle();

    expect(find.text('Luyện Thi THPT'), findsOneWidget);
    expect(find.text('Không gian người học'), findsOneWidget);
    expect(find.text('Minh Anh'), findsOneWidget);
    expect(find.text('Danh sách đề thi'), findsOneWidget);
    expect(find.text('Tất cả (5)'), findsOneWidget);
    expect(
      find.text('ETS Reading Test — Reading v10 (Part 5, 6, 7)'),
      findsOneWidget,
    );
    expect(
      find.text('Đề thi thử THPT Quốc gia môn Toán — Số 01'),
      findsOneWidget,
    );

    await tester.tap(find.text('Toán học'));
    await tester.pumpAndSettle();

    expect(
      find.text('Đề thi thử THPT Quốc gia môn Toán — Số 01'),
      findsOneWidget,
    );
    expect(
      find.text('ETS Reading Test — Reading v10 (Part 5, 6, 7)'),
      findsNothing,
    );
  });

  testWidgets(
    'Taking exam supports selecting, clearing, drawer navigation, and grading',
    (tester) async {
      setMobileSize(tester);

      await tester.pumpWidget(const StudentExamApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Bắt đầu làm bài').first);
      await tester.pumpAndSettle();

      expect(find.text('Câu 101'), findsOneWidget);
      expect(find.text('Chưa trả lời'), findsOneWidget);
      expect(find.text('Đã làm 0/16 câu • Lưu tạm tự động'), findsOneWidget);

      // Chọn đáp án B cho câu 101 (đáp án đúng)
      await tester.tap(find.text('you'));
      await tester.pump();
      expect(find.text('Đã chọn B'), findsOneWidget);
      expect(find.text('Đã làm 1/16 câu • Lưu tạm tự động'), findsOneWidget);

      // Hủy lựa chọn rồi chọn lại B
      await tester.tap(find.text('Hủy lựa chọn'));
      await tester.pump();
      expect(find.text('Chưa trả lời'), findsOneWidget);
      await tester.tap(find.text('you'));
      await tester.pump();

      // Mở bảng câu hỏi và nhảy tới câu 131 (có đoạn văn Part 6)
      await tester.tap(find.text('Bảng câu'));
      await tester.pumpAndSettle();
      expect(find.text('Danh sách câu hỏi'), findsOneWidget);
      await tester.tap(find.text('Câu 131'));
      await tester.pumpAndSettle();

      expect(
        find.text('Part 6 • Questions 131–134 (Server Maintenance Memo)'),
        findsOneWidget,
      );
      // Chọn sai đáp án A (đáp án đúng là B)
      await tester.ensureVisible(find.text('suggest'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('suggest'));
      await tester.pump();

      // Mở hộp thoại nộp bài
      await tester.tap(find.text('Nộp bài thi'));
      await tester.pumpAndSettle();
      expect(find.text('Còn 14 câu chưa hoàn thành'), findsOneWidget);

      await tester.tap(find.text('Xác nhận nộp bài'));
      await tester.pumpAndSettle();

      // Xác minh màn hình kết quả: 1 đúng, 1 sai, 14 bỏ qua => 0,63 / 10
      expect(find.text('Kết quả bài thi'), findsOneWidget);
      expect(find.text('Đã chấm điểm tự động'), findsOneWidget);
      expect(find.text('0,63 / 10'), findsOneWidget);
      expect(find.text('Bạn chọn: B • Đáp án đúng: B'), findsOneWidget);
      expect(find.text('Bạn chọn: A • Đáp án đúng: B'), findsOneWidget);

      // Lọc theo câu sai
      await tester.tap(find.text('Sai').first);
      await tester.pumpAndSettle();
      expect(find.text('Câu 131'), findsOneWidget);
      expect(find.text('Câu 101'), findsNothing);
    },
  );

  testWidgets('Shows low-time warning banner when under 5 minutes left', (
    tester,
  ) async {
    setMobileSize(tester);

    await tester.pumpWidget(
      MaterialApp(
        home: ExamTakingPage(
          exam: sampleStudentExams[1],
          initialDurationSeconds: 180,
        ),
      ),
    );
    await tester.pump();

    expect(find.text('03:00'), findsOneWidget);
    expect(
      find.text(
        'Sắp hết giờ làm bài! Hệ thống sẽ tự động thu bài khi đồng hồ về 00:00.',
      ),
      findsOneWidget,
    );
  });
}
