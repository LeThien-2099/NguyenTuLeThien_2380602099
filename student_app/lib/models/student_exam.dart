enum ExamSubject {
  all('all', 'Tất cả'),
  math('toan', 'Toán học'),
  physics('ly', 'Vật lý'),
  chemistry('hoa', 'Hóa học'),
  english('anh', 'Tiếng Anh');

  const ExamSubject(this.code, this.label);

  final String code;
  final String label;
}

class StudentExamOption {
  const StudentExamOption({required this.id, required this.text});

  final String id;
  final String text;

  Map<String, Object?> toJson() => {'id': id, 'text': text};

  factory StudentExamOption.fromJson(Map<String, dynamic> json) =>
      StudentExamOption(
        id: json['id'] as String,
        text: json['text'] as String,
      );
}

class StudentQuestion {
  const StudentQuestion({
    required this.number,
    required this.text,
    required this.options,
    required this.correctOptionId,
    this.passageLabel,
    this.passage,
  });

  final int number;
  final String text;
  final List<StudentExamOption> options;
  final String correctOptionId;
  final String? passageLabel;
  final String? passage;

  bool get hasPassage => passage != null && passage!.trim().isNotEmpty;

  Map<String, Object?> toJson() => {
    'number': number,
    'text': text,
    'options': options.map((option) => option.toJson()).toList(),
    'correctOptionId': correctOptionId,
    if (passageLabel != null) 'passageLabel': passageLabel,
    if (passage != null) 'passage': passage,
  };

  factory StudentQuestion.fromJson(Map<String, dynamic> json) =>
      StudentQuestion(
        number: json['number'] as int,
        text: json['text'] as String,
        options: (json['options'] as List<dynamic>)
            .map(
              (option) =>
                  StudentExamOption.fromJson(option as Map<String, dynamic>),
            )
            .toList(),
        correctOptionId: json['correctOptionId'] as String,
        passageLabel: json['passageLabel'] as String?,
        passage: json['passage'] as String?,
      );
}

class StudentExam {
  const StudentExam({
    required this.id,
    required this.code,
    required this.subject,
    required this.tagLine,
    required this.title,
    required this.headerTitle,
    required this.durationMinutes,
    required this.displayQuestionCount,
    required this.defaultStatusText,
    required this.questions,
  });

  final String id;
  final String code;
  final ExamSubject subject;
  final String tagLine;
  final String title;
  final String headerTitle;
  final int durationMinutes;

  /// Số câu hiển thị trên thẻ đề thi (ví dụ: 100 câu hỏi cho đề TOEIC gốc).
  final int displayQuestionCount;
  final String defaultStatusText;
  final List<StudentQuestion> questions;

  int get totalPlayableQuestions => questions.length;

  /// Chuyển đổi tương thích từ dữ liệu `Exam` JSON của cổng Giảng viên.
  factory StudentExam.fromLecturerJson(
    Map<String, dynamic> json, {
    ExamSubject subject = ExamSubject.english,
    String? tagLine,
  }) {
    final questions = (json['questions'] as List<dynamic>)
        .map((q) => StudentQuestion.fromJson(q as Map<String, dynamic>))
        .toList();
    final title = json['title'] as String;
    final code = json['code'] as String;
    return StudentExam(
      id: json['id'] as String,
      code: code,
      subject: subject,
      tagLine: tagLine ?? '${subject.label} • $code',
      title: title,
      headerTitle: title,
      durationMinutes: json['durationMinutes'] as int,
      displayQuestionCount: questions.length,
      defaultStatusText: 'Đề mới tải lên',
      questions: questions,
    );
  }
}

enum AnswerMatchStatus { correct, wrong, skipped }

class QuestionMatchItem {
  const QuestionMatchItem({
    required this.question,
    required this.selectedOptionId,
    required this.status,
  });

  final StudentQuestion question;
  final String? selectedOptionId;
  final AnswerMatchStatus status;
}

class ExamSubmission {
  const ExamSubmission({
    required this.examId,
    required this.answers,
    required this.timeSpentSeconds,
    required this.submittedAt,
    required this.autoSubmitted,
  });

  final String examId;

  /// Key: số thứ tự câu hỏi (`question.number`), Value: mã đáp án (`A`..`D`).
  final Map<int, String> answers;
  final int timeSpentSeconds;
  final DateTime submittedAt;
  final bool autoSubmitted;

  Map<String, Object?> toJson() => {
    'examId': examId,
    'answers': answers.map((k, v) => MapEntry(k.toString(), v)),
    'timeSpentSeconds': timeSpentSeconds,
    'submittedAt': submittedAt.toUtc().toIso8601String(),
    'autoSubmitted': autoSubmitted,
  };

  factory ExamSubmission.fromJson(Map<String, dynamic> json) {
    final rawAnswers = (json['answers'] as Map<String, dynamic>? ?? const {});
    return ExamSubmission(
      examId: json['examId'] as String,
      answers: rawAnswers.map(
        (key, value) => MapEntry(int.parse(key), value as String),
      ),
      timeSpentSeconds: json['timeSpentSeconds'] as int? ?? 0,
      submittedAt: json['submittedAt'] != null
          ? DateTime.parse(json['submittedAt'] as String)
          : DateTime.now(),
      autoSubmitted: json['autoSubmitted'] as bool? ?? false,
    );
  }
}

class ExamGradeReport {
  const ExamGradeReport({
    required this.exam,
    required this.submission,
    required this.items,
    required this.correctCount,
    required this.wrongCount,
    required this.skippedCount,
    required this.scoreOutOfTen,
  });

  final StudentExam exam;
  final ExamSubmission submission;
  final List<QuestionMatchItem> items;
  final int correctCount;
  final int wrongCount;
  final int skippedCount;
  final double scoreOutOfTen;

  factory ExamGradeReport.evaluate({
    required StudentExam exam,
    required ExamSubmission submission,
  }) {
    var correct = 0;
    var wrong = 0;
    var skipped = 0;
    final items = <QuestionMatchItem>[];

    for (final question in exam.questions) {
      final chosen = submission.answers[question.number];
      final AnswerMatchStatus status;
      if (chosen == null || chosen.isEmpty) {
        skipped += 1;
        status = AnswerMatchStatus.skipped;
      } else if (chosen == question.correctOptionId) {
        correct += 1;
        status = AnswerMatchStatus.correct;
      } else {
        wrong += 1;
        status = AnswerMatchStatus.wrong;
      }
      items.add(
        QuestionMatchItem(
          question: question,
          selectedOptionId: chosen,
          status: status,
        ),
      );
    }

    final total = exam.questions.length;
    final score = total == 0 ? 0.0 : (correct / total) * 10.0;

    return ExamGradeReport(
      exam: exam,
      submission: submission,
      items: items,
      correctCount: correct,
      wrongCount: wrong,
      skippedCount: skipped,
      scoreOutOfTen: score,
    );
  }
}
