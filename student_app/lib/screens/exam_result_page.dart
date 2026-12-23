import 'package:material_ui/material_ui.dart';

import '../models/student_exam.dart';
import '../theme/app_theme.dart';
import 'exam_taking_page.dart';

enum _ResultFilter {
  all('Tất cả'),
  correct('Đúng'),
  wrong('Sai'),
  skipped('Bỏ qua');

  const _ResultFilter(this.label);

  final String label;
}

class ExamResultPage extends StatefulWidget {
  const ExamResultPage({super.key, required this.report});

  final ExamGradeReport report;

  @override
  State<ExamResultPage> createState() => _ExamResultPageState();
}

class _ExamResultPageState extends State<ExamResultPage> {
  _ResultFilter _selectedFilter = _ResultFilter.all;

  List<QuestionMatchItem> get _filteredItems {
    switch (_selectedFilter) {
      case _ResultFilter.all:
        return widget.report.items;
      case _ResultFilter.correct:
        return widget.report.items
            .where((item) => item.status == AnswerMatchStatus.correct)
            .toList();
      case _ResultFilter.wrong:
        return widget.report.items
            .where((item) => item.status == AnswerMatchStatus.wrong)
            .toList();
      case _ResultFilter.skipped:
        return widget.report.items
            .where((item) => item.status == AnswerMatchStatus.skipped)
            .toList();
    }
  }

  void _retryExam() {
    Navigator.of(context).pushReplacement<void, void>(
      MaterialPageRoute(
        builder: (_) => ExamTakingPage(
          exam: widget.report.exam,
          clearExistingDraft: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final report = widget.report;
    final filtered = _filteredItems;
    final total = report.exam.questions.length;

    return Scaffold(
      backgroundColor: StudentColors.background,
      body: SafeArea(
        child: StudentViewportFrame(
          child: Column(
            children: [
              _ResultHeader(onBack: () => Navigator.of(context).pop()),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    StudentSpacing.pageMargin,
                    StudentSpacing.lg,
                    StudentSpacing.pageMargin,
                    StudentSpacing.xl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _ScoreHeroCard(report: report),
                      const SizedBox(height: StudentSpacing.xl),
                      Row(
                        children: [
                          Expanded(
                            child: _SummaryStatCard(
                              icon: Icons.check_circle_outline_rounded,
                              count: report.correctCount,
                              label: 'Câu đúng',
                              backgroundColor: StudentColors.successContainer,
                              foregroundColor: StudentColors.onSuccessContainer,
                            ),
                          ),
                          const SizedBox(width: StudentSpacing.sm),
                          Expanded(
                            child: _SummaryStatCard(
                              icon: Icons.cancel_outlined,
                              count: report.wrongCount,
                              label: 'Câu sai',
                              backgroundColor: StudentColors.errorContainer,
                              foregroundColor: StudentColors.onErrorContainer,
                            ),
                          ),
                          const SizedBox(width: StudentSpacing.sm),
                          Expanded(
                            child: _SummaryStatCard(
                              icon: Icons.remove_circle_outline_rounded,
                              count: report.skippedCount,
                              label: 'Bỏ qua',
                              backgroundColor: StudentColors.warningContainer,
                              foregroundColor: StudentColors.onWarningContainer,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: StudentSpacing.xl),
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'So khớp đáp án',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: StudentColors.onSurface,
                              ),
                            ),
                          ),
                          Text(
                            '$total câu hỏi',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: StudentColors.onSurfaceVariant,
                              fontFeatures: studentTabularFigures,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: StudentSpacing.md),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (
                              var i = 0;
                              i < _ResultFilter.values.length;
                              i++
                            ) ...[
                              _ResultFilterPill(
                                label: _ResultFilter.values[i].label,
                                selected:
                                    _ResultFilter.values[i] == _selectedFilter,
                                onTap: () => setState(
                                  () => _selectedFilter =
                                      _ResultFilter.values[i],
                                ),
                              ),
                              if (i < _ResultFilter.values.length - 1)
                                const SizedBox(width: StudentSpacing.sm),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: StudentSpacing.md),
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
                            'Không có câu hỏi nào thuộc bộ lọc này.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: StudentColors.onSurfaceVariant,
                            ),
                          ),
                        )
                      else
                        for (var i = 0; i < filtered.length; i++) ...[
                          _MatchRowCard(item: filtered[i]),
                          if (i < filtered.length - 1)
                            const SizedBox(height: StudentSpacing.sm),
                        ],
                    ],
                  ),
                ),
              ),
              _ResultBottomBar(
                onRetry: _retryExam,
                onBackToList: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultHeader extends StatelessWidget {
  const _ResultHeader({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: StudentColors.background,
        border: Border(
          bottom: BorderSide(
            color: StudentColors.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: StudentSpacing.pageMargin,
        vertical: StudentSpacing.md,
      ),
      child: Row(
        children: [
          Material(
            color: StudentColors.surfaceLow,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onBack,
              child: const SizedBox(
                width: 40,
                height: 40,
                child: Icon(
                  Icons.arrow_back_rounded,
                  size: 20,
                  color: StudentColors.onSurface,
                ),
              ),
            ),
          ),
          const Expanded(
            child: Text(
              'Kết quả bài thi',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: StudentColors.onSurface,
              ),
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }
}

class _ScoreHeroCard extends StatelessWidget {
  const _ScoreHeroCard({required this.report});

  final ExamGradeReport report;

  @override
  Widget build(BuildContext context) {
    final scoreLabel = formatVietnameseScore(report.scoreOutOfTen);
    final elapsedLabel = formatElapsedVietnamese(
      report.submission.timeSpentSeconds,
    );
    final total = report.exam.questions.length;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(StudentSpacing.xl),
      decoration: BoxDecoration(
        color: StudentColors.surfaceLowest,
        borderRadius: BorderRadius.circular(StudentRadii.lg),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: StudentColors.successContainer,
              borderRadius: BorderRadius.circular(StudentRadii.pill),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.verified_outlined,
                  size: 15,
                  color: StudentColors.onSuccessContainer,
                ),
                SizedBox(width: 4),
                Text(
                  'Đã chấm điểm tự động',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: StudentColors.onSuccessContainer,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: StudentSpacing.md),
          Text(
            '$scoreLabel / 10',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: StudentColors.primary,
              letterSpacing: -0.5,
              height: 1.2,
              fontFeatures: studentTabularFigures,
            ),
          ),
          const SizedBox(height: StudentSpacing.xs),
          Text(
            report.exam.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: StudentColors.onSurface,
              height: 1.38,
            ),
          ),
          const SizedBox(height: StudentSpacing.xs),
          Text(
            'Thời gian làm bài: $elapsedLabel • Tổng $total câu',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              color: StudentColors.onSurfaceVariant,
              fontFeatures: studentTabularFigures,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryStatCard extends StatelessWidget {
  const _SummaryStatCard({
    required this.icon,
    required this.count,
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  final IconData icon;
  final int count;
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(StudentSpacing.md),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(StudentRadii.lg),
      ),
      child: Column(
        children: [
          Icon(icon, size: 20, color: foregroundColor),
          const SizedBox(height: StudentSpacing.xs),
          Text(
            '$count',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: foregroundColor,
              fontFeatures: studentTabularFigures,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: foregroundColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultFilterPill extends StatelessWidget {
  const _ResultFilterPill({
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
        borderRadius: BorderRadius.circular(StudentRadii.pill),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: selected
                  ? StudentColors.onPrimary
                  : StudentColors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}

class _MatchRowCard extends StatelessWidget {
  const _MatchRowCard({required this.item});

  final QuestionMatchItem item;

  @override
  Widget build(BuildContext context) {
    final chosen = item.selectedOptionId;
    final detail = chosen != null && chosen.isNotEmpty
        ? 'Bạn chọn: $chosen • Đáp án đúng: ${item.question.correctOptionId}'
        : 'Chưa chọn đáp án • Đáp án đúng: ${item.question.correctOptionId}';

    final (badgeLabel, badgeIcon, badgeBg, badgeFg) = switch (item.status) {
      AnswerMatchStatus.correct => (
        'Đúng',
        Icons.check_circle_outline_rounded,
        StudentColors.successContainer,
        StudentColors.onSuccessContainer,
      ),
      AnswerMatchStatus.wrong => (
        'Sai',
        Icons.cancel_outlined,
        StudentColors.errorContainer,
        StudentColors.onErrorContainer,
      ),
      AnswerMatchStatus.skipped => (
        'Bỏ qua',
        Icons.remove_circle_outline_rounded,
        StudentColors.warningContainer,
        StudentColors.onWarningContainer,
      ),
    };

    return Container(
      padding: const EdgeInsets.all(StudentSpacing.lg),
      decoration: BoxDecoration(
        color: StudentColors.surfaceLowest,
        borderRadius: BorderRadius.circular(StudentRadii.lg),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Câu ${item.question.number}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: StudentColors.onSurface,
                    fontFeatures: studentTabularFigures,
                  ),
                ),
                const SizedBox(height: StudentSpacing.xs),
                Text(
                  detail,
                  style: const TextStyle(
                    fontSize: 14,
                    color: StudentColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: StudentSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(StudentRadii.pill),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(badgeIcon, size: 15, color: badgeFg),
                const SizedBox(width: 4),
                Text(
                  badgeLabel,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: badgeFg,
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

class _ResultBottomBar extends StatelessWidget {
  const _ResultBottomBar({
    required this.onRetry,
    required this.onBackToList,
  });

  final VoidCallback onRetry;
  final VoidCallback onBackToList;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: StudentColors.background,
        border: Border(
          top: BorderSide(
            color: StudentColors.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: StudentSpacing.pageMargin,
        vertical: StudentSpacing.md,
      ),
      child: Row(
        children: [
          Expanded(
            child: FilledButton(
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                backgroundColor: StudentColors.surfaceContainer,
                foregroundColor: StudentColors.onSurface,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Làm lại đề này'),
            ),
          ),
          const SizedBox(width: StudentSpacing.sm),
          Expanded(
            child: FilledButton(
              onPressed: onBackToList,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Về danh sách đề'),
            ),
          ),
        ],
      ),
    );
  }
}
