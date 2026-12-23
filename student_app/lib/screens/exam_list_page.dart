import 'package:material_ui/material_ui.dart';

import '../data/sample_exams.dart';
import '../models/student_exam.dart';
import '../services/student_exam_storage.dart';
import '../theme/app_theme.dart';
import 'exam_taking_page.dart';

class ExamListPage extends StatefulWidget {
  const ExamListPage({
    super.key,
    this.exams = sampleStudentExams,
    this.studentName = defaultStudentName,
  });

  final List<StudentExam> exams;
  final String studentName;

  @override
  State<ExamListPage> createState() => _ExamListPageState();
}

class _ExamListPageState extends State<ExamListPage> {
  ExamSubject _selectedSubject = ExamSubject.all;
  Map<String, double> _latestScores = {};

  @override
  void initState() {
    super.initState();
    _loadScores();
  }

  Future<void> _loadScores() async {
    try {
      final scores = await StudentExamStorage.loadLatestScores();
      if (!mounted) return;
      setState(() => _latestScores = scores);
    } catch (_) {
      // Bỏ qua lỗi đọc bộ nhớ cục bộ trong môi trường không hỗ trợ.
    }
  }

  List<StudentExam> get _filteredExams {
    if (_selectedSubject == ExamSubject.all) return widget.exams;
    return widget.exams
        .where((exam) => exam.subject == _selectedSubject)
        .toList();
  }

  String _statusTextFor(StudentExam exam) {
    final savedScore = _latestScores[exam.id];
    if (savedScore != null) {
      return 'Đã làm: ${formatVietnameseScore(savedScore)} điểm';
    }
    return exam.defaultStatusText;
  }

  Future<void> _openExam(StudentExam exam) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => ExamTakingPage(exam: exam),
      ),
    );
    await _loadScores();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredExams;

    return Scaffold(
      backgroundColor: StudentColors.background,
      body: SafeArea(
        child: StudentViewportFrame(
          child: Column(
            children: [
              _ExamListHeader(studentName: widget.studentName),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    StudentSpacing.pageMargin,
                    StudentSpacing.xs,
                    StudentSpacing.pageMargin,
                    StudentSpacing.xl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Danh sách đề thi',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: StudentColors.onSurface,
                          height: 1.33,
                          letterSpacing: -0.25,
                        ),
                      ),
                      const SizedBox(height: StudentSpacing.xs),
                      const Text(
                        'Chọn đề thi phù hợp để bắt đầu làm bài tính giờ và nhận kết quả chấm tự động.',
                        style: TextStyle(
                          fontSize: 14,
                          color: StudentColors.onSurfaceVariant,
                          height: 1.43,
                        ),
                      ),
                      const SizedBox(height: StudentSpacing.xl),
                      _SubjectFilterStrip(
                        totalCount: widget.exams.length,
                        selectedSubject: _selectedSubject,
                        onSelected: (subject) {
                          setState(() => _selectedSubject = subject);
                        },
                      ),
                      const SizedBox(height: StudentSpacing.lg),
                      if (filtered.isEmpty)
                        Container(
                          padding: const EdgeInsets.all(StudentSpacing.xl),
                          decoration: BoxDecoration(
                            color: StudentColors.surfaceLowest,
                            borderRadius: BorderRadius.circular(
                              StudentRadii.lg,
                            ),
                          ),
                          child: const Text(
                            'Chưa có đề thi cho môn học này.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: StudentColors.onSurfaceVariant,
                            ),
                          ),
                        )
                      else
                        for (var i = 0; i < filtered.length; i++) ...[
                          _ExamCard(
                            exam: filtered[i],
                            statusText: _statusTextFor(filtered[i]),
                            onStart: () => _openExam(filtered[i]),
                          ),
                          if (i < filtered.length - 1)
                            const SizedBox(height: StudentSpacing.lg),
                        ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExamListHeader extends StatelessWidget {
  const _ExamListHeader({required this.studentName});

  final String studentName;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: StudentColors.background,
      padding: const EdgeInsets.fromLTRB(
        StudentSpacing.pageMargin,
        StudentSpacing.lg,
        StudentSpacing.pageMargin,
        StudentSpacing.md,
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: StudentColors.primary,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.menu_book_rounded,
              size: 18,
              color: StudentColors.onPrimary,
            ),
          ),
          const SizedBox(width: StudentSpacing.sm),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Luyện Thi THPT',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: StudentColors.onSurface,
                    height: 1.25,
                  ),
                ),
                Text(
                  'Không gian người học',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: StudentColors.onSurfaceVariant,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: StudentSpacing.sm),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: StudentColors.surfaceLow,
              borderRadius: BorderRadius.circular(StudentRadii.pill),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.person_outline_rounded,
                  size: 15,
                  color: StudentColors.primary,
                ),
                const SizedBox(width: 4),
                Text(
                  studentName,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: StudentColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SubjectFilterStrip extends StatelessWidget {
  const _SubjectFilterStrip({
    required this.totalCount,
    required this.selectedSubject,
    required this.onSelected,
  });

  final int totalCount;
  final ExamSubject selectedSubject;
  final ValueChanged<ExamSubject> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < ExamSubject.values.length; i++) ...[
            _FilterPill(
              label: ExamSubject.values[i] == ExamSubject.all
                  ? 'Tất cả ($totalCount)'
                  : ExamSubject.values[i].label,
              selected: ExamSubject.values[i] == selectedSubject,
              onTap: () => onSelected(ExamSubject.values[i]),
            ),
            if (i < ExamSubject.values.length - 1)
              const SizedBox(width: StudentSpacing.sm),
          ],
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? StudentColors.primary
          : StudentColors.surfaceContainer,
      borderRadius: BorderRadius.circular(StudentRadii.pill),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(StudentRadii.pill),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
              color: selected
                  ? StudentColors.onPrimary
                  : StudentColors.onSurface,
              fontFeatures: studentTabularFigures,
            ),
          ),
        ),
      ),
    );
  }
}

class _ExamCard extends StatelessWidget {
  const _ExamCard({
    required this.exam,
    required this.statusText,
    required this.onStart,
  });

  final StudentExam exam;
  final String statusText;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(StudentSpacing.lg),
      decoration: BoxDecoration(
        color: StudentColors.surfaceLowest,
        borderRadius: BorderRadius.circular(StudentRadii.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            exam.tagLine,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: StudentColors.primary,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: StudentSpacing.xs),
          Text(
            exam.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: StudentColors.onSurface,
              height: 1.33,
            ),
          ),
          const SizedBox(height: StudentSpacing.md),
          Wrap(
            spacing: StudentSpacing.sm,
            runSpacing: StudentSpacing.sm,
            children: [
              _MetaBadge(
                icon: Icons.schedule_rounded,
                label: '${exam.durationMinutes} phút',
              ),
              _MetaBadge(
                icon: Icons.quiz_outlined,
                label: '${exam.displayQuestionCount} câu hỏi',
              ),
            ],
          ),
          const SizedBox(height: StudentSpacing.md),
          Row(
            children: [
              Expanded(
                child: Text(
                  statusText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    color: StudentColors.onSurfaceVariant,
                    fontFeatures: studentTabularFigures,
                  ),
                ),
              ),
              const SizedBox(width: StudentSpacing.sm),
              FilledButton(
                onPressed: onStart,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                ),
                child: const Text('Bắt đầu làm bài'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaBadge extends StatelessWidget {
  const _MetaBadge({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: StudentColors.surfaceContainer,
        borderRadius: BorderRadius.circular(StudentRadii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: StudentColors.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: StudentColors.onSurfaceVariant,
              fontFeatures: studentTabularFigures,
            ),
          ),
        ],
      ),
    );
  }
}
