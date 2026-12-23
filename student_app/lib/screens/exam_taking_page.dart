import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/student_exam.dart';
import '../services/student_exam_storage.dart';
import '../theme/app_theme.dart';
import 'exam_result_page.dart';

class ExamTakingPage extends StatefulWidget {
  const ExamTakingPage({
    super.key,
    required this.exam,
    this.initialDurationSeconds,
    this.clearExistingDraft = false,
  });

  final StudentExam exam;

  /// Ghi đè thời gian bắt đầu (hữu ích khi kiểm thử cảnh báo sắp hết giờ / tự khóa).
  final int? initialDurationSeconds;
  final bool clearExistingDraft;

  @override
  State<ExamTakingPage> createState() => _ExamTakingPageState();
}

class _ExamTakingPageState extends State<ExamTakingPage> {
  static const int _lowTimeThresholdSeconds = 300;

  late final int _totalSeconds;
  late int _remainingSeconds;
  Timer? _countdownTimer;

  int _currentIndex = 0;
  Map<int, String> _answers = {};
  bool _isLocked = false;
  bool _isSubmitting = false;

  StudentQuestion get _currentQuestion => widget.exam.questions[_currentIndex];
  int get _totalQuestions => widget.exam.questions.length;

  @override
  void initState() {
    super.initState();
    _totalSeconds =
        widget.initialDurationSeconds ?? widget.exam.durationMinutes * 60;
    _remainingSeconds = _totalSeconds;
    _initDraft();
    _startTimer();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  Future<void> _initDraft() async {
    try {
      if (widget.clearExistingDraft) {
        await StudentExamStorage.clearDraftAnswers(widget.exam.id);
        return;
      }
      final saved = await StudentExamStorage.loadDraftAnswers(widget.exam.id);
      if (!mounted || saved.isEmpty) return;
      final validNumbers = widget.exam.questions.map((q) => q.number).toSet();
      final filtered = <int, String>{
        for (final entry in saved.entries)
          if (validNumbers.contains(entry.key)) entry.key: entry.value,
      };
      if (filtered.isNotEmpty) {
        setState(() => _answers = filtered);
      }
    } catch (_) {
      // Bỏ qua lỗi đọc nháp cục bộ.
    }
  }

  void _startTimer() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_remainingSeconds <= 1) {
        timer.cancel();
        setState(() {
          _remainingSeconds = 0;
          _isLocked = true;
        });
        _submitExam(autoSubmitted: true);
        return;
      }
      setState(() => _remainingSeconds -= 1);
    });
  }

  Future<void> _persistDraft() async {
    try {
      await StudentExamStorage.saveDraftAnswers(widget.exam.id, _answers);
    } catch (_) {
      // Bỏ qua lỗi lưu nháp cục bộ.
    }
  }

  void _toggleOption(String optionId) {
    if (_isLocked || _isSubmitting) return;
    final questionNumber = _currentQuestion.number;
    setState(() {
      if (_answers[questionNumber] == optionId) {
        _answers.remove(questionNumber);
      } else {
        _answers[questionNumber] = optionId;
      }
    });
    _persistDraft();
  }

  void _clearCurrentChoice() {
    if (_isLocked || _isSubmitting) return;
    final questionNumber = _currentQuestion.number;
    if (!_answers.containsKey(questionNumber)) return;
    setState(() => _answers.remove(questionNumber));
    _persistDraft();
  }

  Future<void> _showSubmitDialog() async {
    if (_isSubmitting) return;
    final unanswered = _totalQuestions - _answers.length;

    final confirmed = await showDialog<bool>(
      context: context,
      barrierColor: StudentColors.onSurface.withValues(alpha: 0.4),
      builder: (dialogContext) {
        final hasUnanswered = unanswered > 0;
        return AlertDialog(
          backgroundColor: StudentColors.surfaceLowest,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(StudentRadii.xl),
          ),
          titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
          contentPadding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
          title: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: hasUnanswered
                      ? StudentColors.warningContainer
                      : StudentColors.successContainer,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(
                  hasUnanswered
                      ? Icons.warning_amber_rounded
                      : Icons.check_circle_outline_rounded,
                  size: 20,
                  color: hasUnanswered
                      ? StudentColors.onWarningContainer
                      : StudentColors.onSuccessContainer,
                ),
              ),
              const SizedBox(width: StudentSpacing.md),
              Expanded(
                child: Text(
                  hasUnanswered
                      ? 'Còn $unanswered câu chưa hoàn thành'
                      : 'Xác nhận nộp bài thi',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: StudentColors.onSurface,
                  ),
                ),
              ),
            ],
          ),
          content: Text(
            hasUnanswered
                ? 'Các câu chưa chọn đáp án sẽ được tính là câu bỏ qua khi chấm điểm. Bạn có chắc chắn muốn nộp bài ngay?'
                : 'Bạn đã hoàn thành đủ $_totalQuestions/$_totalQuestions câu hỏi. Hệ thống sẽ chấm điểm tự động ngay sau khi nộp.',
            style: const TextStyle(
              fontSize: 14,
              color: StudentColors.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              style: TextButton.styleFrom(
                backgroundColor: StudentColors.surfaceContainer,
                foregroundColor: StudentColors.onSurface,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
              child: const Text('Kiểm tra lại'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
              child: const Text('Xác nhận nộp bài'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      await _submitExam(autoSubmitted: false);
    }
  }

  Future<void> _submitExam({required bool autoSubmitted}) async {
    if (_isSubmitting) return;
    _isSubmitting = true;
    _countdownTimer?.cancel();

    final submission = ExamSubmission(
      examId: widget.exam.id,
      answers: Map<int, String>.from(_answers),
      timeSpentSeconds: _totalSeconds - _remainingSeconds,
      submittedAt: DateTime.now(),
      autoSubmitted: autoSubmitted,
    );
    final report = ExamGradeReport.evaluate(
      exam: widget.exam,
      submission: submission,
    );

    try {
      await StudentExamStorage.saveSubmission(report);
    } catch (_) {
      // Vẫn mở màn kết quả kể cả khi bộ nhớ cục bộ không khả dụng.
    }

    if (!mounted) return;
    await Navigator.of(context).pushReplacement<void, void>(
      MaterialPageRoute(
        builder: (_) => ExamResultPage(report: report),
      ),
    );
  }

  void _openQuestionDrawer() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: StudentColors.surfaceLowest,
      barrierColor: StudentColors.onSurface.withValues(alpha: 0.4),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(StudentRadii.xl),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(StudentSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Danh sách câu hỏi',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: StudentColors.onSurface,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Đóng bảng câu hỏi',
                      onPressed: () => Navigator.of(sheetContext).pop(),
                      style: IconButton.styleFrom(
                        backgroundColor: StudentColors.surfaceLow,
                        foregroundColor: StudentColors.onSurface,
                      ),
                      icon: const Icon(Icons.close_rounded, size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: StudentSpacing.lg),
                Flexible(
                  child: GridView.builder(
                    shrinkWrap: true,
                    itemCount: widget.exam.questions.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 5,
                          crossAxisSpacing: StudentSpacing.sm,
                          mainAxisSpacing: StudentSpacing.sm,
                          childAspectRatio: 1.5,
                        ),
                    itemBuilder: (_, index) {
                      final question = widget.exam.questions[index];
                      final isAnswered = _answers.containsKey(question.number);
                      final isCurrent = index == _currentIndex;
                      final bg = isCurrent
                          ? StudentColors.primary
                          : isAnswered
                          ? StudentColors.successContainer
                          : StudentColors.surfaceContainer;
                      final fg = isCurrent
                          ? StudentColors.onPrimary
                          : isAnswered
                          ? StudentColors.onSuccessContainer
                          : StudentColors.onSurfaceVariant;

                      return Material(
                        color: bg,
                        borderRadius: BorderRadius.circular(StudentRadii.md),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(StudentRadii.md),
                          onTap: () {
                            setState(() => _currentIndex = index);
                            Navigator.of(sheetContext).pop();
                          },
                          child: Center(
                            child: Text(
                              'Câu ${question.number}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: fg,
                                fontFeatures: studentTabularFigures,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = _currentQuestion;
    final selectedOptionId = _answers[question.number];
    final isLowTime =
        _remainingSeconds > 0 && _remainingSeconds <= _lowTimeThresholdSeconds;

    return Scaffold(
      backgroundColor: StudentColors.background,
      body: SafeArea(
        child: StudentViewportFrame(
          child: Column(
            children: [
              _TakingHeader(
                title: widget.exam.headerTitle,
                answeredCount: _answers.length,
                totalCount: _totalQuestions,
                remainingSeconds: _remainingSeconds,
                isLowTime: isLowTime,
                isLocked: _isLocked,
                onBack: () => Navigator.of(context).pop(),
              ),
              _QuestionPillStrip(
                questions: widget.exam.questions,
                currentIndex: _currentIndex,
                answers: _answers,
                onSelectIndex: (index) => setState(() => _currentIndex = index),
                onOpenDrawer: _openQuestionDrawer,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    StudentSpacing.pageMargin,
                    StudentSpacing.xs,
                    StudentSpacing.pageMargin,
                    StudentSpacing.xl,
                  ),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(StudentSpacing.lg),
                    decoration: BoxDecoration(
                      color: StudentColors.surfaceLowest,
                      borderRadius: BorderRadius.circular(StudentRadii.lg),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: StudentColors.surfaceVariant,
                                borderRadius: BorderRadius.circular(
                                  StudentRadii.pill,
                                ),
                              ),
                              child: Text(
                                'Câu ${question.number}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: StudentColors.onSurfaceVariant,
                                  fontFeatures: studentTabularFigures,
                                ),
                              ),
                            ),
                            const SizedBox(width: StudentSpacing.sm),
                            Expanded(
                              child: Text(
                                selectedOptionId != null
                                    ? 'Đã chọn $selectedOptionId'
                                    : 'Chưa trả lời',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: selectedOptionId != null
                                      ? StudentColors.primary
                                      : StudentColors.onSurfaceVariant,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed:
                                  selectedOptionId == null || _isLocked
                                  ? null
                                  : _clearCurrentChoice,
                              child: const Text('Hủy lựa chọn'),
                            ),
                          ],
                        ),
                        if (question.hasPassage) ...[
                          const SizedBox(height: StudentSpacing.md),
                          Container(
                            padding: const EdgeInsets.all(StudentSpacing.md),
                            decoration: BoxDecoration(
                              color: StudentColors.surfaceLow,
                              borderRadius: BorderRadius.circular(
                                StudentRadii.md,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  question.passageLabel ?? 'Đoạn văn đọc hiểu',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: StudentColors.primary,
                                  ),
                                ),
                                const SizedBox(height: StudentSpacing.xs),
                                Text(
                                  question.passage!,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: StudentColors.onSurface,
                                    height: 1.48,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: StudentSpacing.lg),
                        Text(
                          question.text,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: StudentColors.onSurface,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: StudentSpacing.lg),
                        for (
                          var i = 0;
                          i < question.options.length;
                          i++
                        ) ...[
                          _AnswerOptionCard(
                            option: question.options[i],
                            selected:
                                selectedOptionId == question.options[i].id,
                            locked: _isLocked,
                            onTap: () => _toggleOption(question.options[i].id),
                          ),
                          if (i < question.options.length - 1)
                            const SizedBox(height: StudentSpacing.md),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              _TakingBottomDock(
                canGoPrev: _currentIndex > 0,
                canGoNext: _currentIndex < _totalQuestions - 1,
                onPrev: () => setState(() => _currentIndex -= 1),
                onNext: () => setState(() => _currentIndex += 1),
                onSubmit: _showSubmitDialog,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TakingHeader extends StatelessWidget {
  const _TakingHeader({
    required this.title,
    required this.answeredCount,
    required this.totalCount,
    required this.remainingSeconds,
    required this.isLowTime,
    required this.isLocked,
    required this.onBack,
  });

  final String title;
  final int answeredCount;
  final int totalCount;
  final int remainingSeconds;
  final bool isLowTime;
  final bool isLocked;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final timerBg = isLocked
        ? StudentColors.errorContainer
        : isLowTime
        ? StudentColors.warningContainer
        : StudentColors.surfaceContainer;
    final timerFg = isLocked
        ? StudentColors.onErrorContainer
        : isLowTime
        ? StudentColors.onWarningContainer
        : StudentColors.primary;

    return Container(
      decoration: BoxDecoration(
        color: StudentColors.background,
        border: Border(
          bottom: BorderSide(
            color: StudentColors.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(
        StudentSpacing.pageMargin,
        StudentSpacing.md,
        StudentSpacing.pageMargin,
        StudentSpacing.md,
      ),
      child: Column(
        children: [
          Row(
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
              const SizedBox(width: StudentSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: StudentColors.onSurface,
                      ),
                    ),
                    Text(
                      'Đã làm $answeredCount/$totalCount câu • Lưu tạm tự động',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: StudentColors.onSurfaceVariant,
                        fontFeatures: studentTabularFigures,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: StudentSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: timerBg,
                  borderRadius: BorderRadius.circular(StudentRadii.pill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.timer_outlined, size: 18, color: timerFg),
                    const SizedBox(width: 4),
                    Text(
                      formatCountdown(remainingSeconds),
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: timerFg,
                        fontFeatures: studentTabularFigures,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (isLowTime) ...[
            const SizedBox(height: StudentSpacing.sm),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: StudentColors.warningContainer,
                borderRadius: BorderRadius.circular(StudentRadii.md),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    size: 18,
                    color: StudentColors.onWarningContainer,
                  ),
                  SizedBox(width: StudentSpacing.sm),
                  Expanded(
                    child: Text(
                      'Sắp hết giờ làm bài! Hệ thống sẽ tự động thu bài khi đồng hồ về 00:00.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: StudentColors.onWarningContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (isLocked) ...[
            const SizedBox(height: StudentSpacing.sm),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: StudentColors.errorContainer,
                borderRadius: BorderRadius.circular(StudentRadii.md),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.lock_outline_rounded,
                    size: 18,
                    color: StudentColors.onErrorContainer,
                  ),
                  SizedBox(width: StudentSpacing.sm),
                  Expanded(
                    child: Text(
                      'Đã hết thời gian thi. Quyền chọn đáp án đã bị khóa và bài làm đang được thu tự động.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: StudentColors.onErrorContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _QuestionPillStrip extends StatelessWidget {
  const _QuestionPillStrip({
    required this.questions,
    required this.currentIndex,
    required this.answers,
    required this.onSelectIndex,
    required this.onOpenDrawer,
  });

  final List<StudentQuestion> questions;
  final int currentIndex;
  final Map<int, String> answers;
  final ValueChanged<int> onSelectIndex;
  final VoidCallback onOpenDrawer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        StudentSpacing.pageMargin,
        StudentSpacing.md,
        StudentSpacing.pageMargin,
        StudentSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (var i = 0; i < questions.length; i++) ...[
                    _QuestionNumberPill(
                      number: questions[i].number,
                      isCurrent: i == currentIndex,
                      isAnswered: answers.containsKey(questions[i].number),
                      onTap: () => onSelectIndex(i),
                    ),
                    if (i < questions.length - 1)
                      const SizedBox(width: StudentSpacing.sm),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(width: StudentSpacing.sm),
          Material(
            color: StudentColors.surfaceLow,
            borderRadius: BorderRadius.circular(StudentRadii.pill),
            child: InkWell(
              borderRadius: BorderRadius.circular(StudentRadii.pill),
              onTap: onOpenDrawer,
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.grid_view_rounded,
                      size: 16,
                      color: StudentColors.onSurface,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Bảng câu',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: StudentColors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuestionNumberPill extends StatelessWidget {
  const _QuestionNumberPill({
    required this.number,
    required this.isCurrent,
    required this.isAnswered,
    required this.onTap,
  });

  final int number;
  final bool isCurrent;
  final bool isAnswered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = isCurrent
        ? StudentColors.primary
        : isAnswered
        ? StudentColors.successContainer
        : StudentColors.surfaceContainer;
    final fg = isCurrent
        ? StudentColors.onPrimary
        : isAnswered
        ? StudentColors.onSuccessContainer
        : StudentColors.onSurfaceVariant;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(StudentRadii.pill),
      child: InkWell(
        borderRadius: BorderRadius.circular(StudentRadii.pill),
        onTap: onTap,
        child: Container(
          height: 36,
          constraints: const BoxConstraints(minWidth: 36),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          alignment: Alignment.center,
          child: Text(
            '$number',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: fg,
              fontFeatures: studentTabularFigures,
            ),
          ),
        ),
      ),
    );
  }
}

class _AnswerOptionCard extends StatelessWidget {
  const _AnswerOptionCard({
    required this.option,
    required this.selected,
    required this.locked,
    required this.onTap,
  });

  final StudentExamOption option;
  final bool selected;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = selected ? StudentColors.primary : StudentColors.surfaceLow;
    final textColor = selected
        ? StudentColors.onPrimary
        : StudentColors.onSurface;
    final badgeBg = selected
        ? StudentColors.onPrimary
        : StudentColors.surfaceHighest;
    final badgeFg = selected ? StudentColors.primary : StudentColors.onSurface;

    return Opacity(
      opacity: locked ? 0.7 : 1,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(StudentRadii.md),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(StudentRadii.md),
          child: InkWell(
            borderRadius: BorderRadius.circular(StudentRadii.md),
            onTap: locked ? null : onTap,
            child: Padding(
              padding: const EdgeInsets.all(StudentSpacing.lg),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: badgeBg,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      option.id,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: badgeFg,
                      ),
                    ),
                  ),
                  const SizedBox(width: StudentSpacing.md),
                  Expanded(
                    child: Text(
                      option.text,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: textColor,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TakingBottomDock extends StatelessWidget {
  const _TakingBottomDock({
    required this.canGoPrev,
    required this.canGoNext,
    required this.onPrev,
    required this.onNext,
    required this.onSubmit,
  });

  final bool canGoPrev;
  final bool canGoNext;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final VoidCallback onSubmit;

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
          _DockNavButton(
            label: 'Trước',
            icon: Icons.chevron_left_rounded,
            leadingIcon: true,
            enabled: canGoPrev,
            onTap: onPrev,
          ),
          const SizedBox(width: StudentSpacing.xs),
          _DockNavButton(
            label: 'Sau',
            icon: Icons.chevron_right_rounded,
            leadingIcon: false,
            enabled: canGoNext,
            onTap: onNext,
          ),
          const SizedBox(width: StudentSpacing.sm),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                onPressed: onSubmit,
                icon: const Icon(Icons.send_rounded, size: 16),
                label: const Text(
                  'Nộp bài thi',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DockNavButton extends StatelessWidget {
  const _DockNavButton({
    required this.label,
    required this.icon,
    required this.leadingIcon,
    required this.enabled,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool leadingIcon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Material(
        color: StudentColors.surfaceContainer,
        borderRadius: BorderRadius.circular(StudentRadii.pill),
        child: InkWell(
          borderRadius: BorderRadius.circular(StudentRadii.pill),
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (leadingIcon) ...[
                  Icon(icon, size: 18, color: StudentColors.onSurface),
                  const SizedBox(width: 2),
                ],
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: StudentColors.onSurface,
                  ),
                ),
                if (!leadingIcon) ...[
                  const SizedBox(width: 2),
                  Icon(icon, size: 18, color: StudentColors.onSurface),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
