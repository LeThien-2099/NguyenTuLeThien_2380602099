import 'package:material_ui/material_ui.dart';

import 'screens/exam_list_page.dart';
import 'theme/app_theme.dart';

void main() => runApp(const StudentExamApp());

/// Ứng dụng Luyện Thi THPT dành riêng cho sinh viên/thí sinh.
class StudentExamApp extends StatelessWidget {
  const StudentExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Luyện Thi THPT — Sinh viên',
      debugShowCheckedModeBanner: false,
      theme: buildStudentTheme(),
      home: const ExamListPage(),
    );
  }
}
