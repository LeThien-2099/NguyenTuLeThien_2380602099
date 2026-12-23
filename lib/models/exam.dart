class ExamOption {
  const ExamOption({required this.id, required this.text});

  final String id;
  final String text;

  Map<String, Object?> toJson() => {'id': id, 'text': text};

  factory ExamOption.fromJson(Map<String, dynamic> json) => ExamOption(
    id: json['id'] as String,
    text: json['text'] as String,
  );
}

class ExamQuestion {
  const ExamQuestion({
    required this.number,
    required this.text,
    required this.options,
    required this.correctOptionId,
  });

  final int number;
  final String text;
  final List<ExamOption> options;
  final String correctOptionId;

  ExamQuestion copyWith({
    int? number,
    String? text,
    List<ExamOption>? options,
    String? correctOptionId,
  }) => ExamQuestion(
    number: number ?? this.number,
    text: text ?? this.text,
    options: options ?? this.options,
    correctOptionId: correctOptionId ?? this.correctOptionId,
  );

  Map<String, Object?> toJson() => {
    'number': number,
    'text': text,
    'options': options.map((option) => option.toJson()).toList(),
    'correctOptionId': correctOptionId,
  };

  factory ExamQuestion.fromJson(Map<String, dynamic> json) => ExamQuestion(
    number: json['number'] as int,
    text: json['text'] as String,
    options: (json['options'] as List<dynamic>)
        .map((option) => ExamOption.fromJson(option as Map<String, dynamic>))
        .toList(),
    correctOptionId: json['correctOptionId'] as String,
  );
}

class Exam {
  const Exam({
    required this.id,
    required this.code,
    required this.title,
    required this.sourceFile,
    required this.durationMinutes,
    required this.shuffleQuestions,
    required this.shuffleAnswers,
    required this.status,
    required this.createdAt,
    required this.questions,
  });

  final String id;
  final String code;
  final String title;
  final String sourceFile;
  final int durationMinutes;
  final bool shuffleQuestions;
  final bool shuffleAnswers;
  final String status;
  final DateTime createdAt;
  final List<ExamQuestion> questions;

  bool get isPublished => status == 'published';

  Exam copyWith({
    String? id,
    String? code,
    String? title,
    String? sourceFile,
    int? durationMinutes,
    bool? shuffleQuestions,
    bool? shuffleAnswers,
    String? status,
    DateTime? createdAt,
    List<ExamQuestion>? questions,
  }) => Exam(
    id: id ?? this.id,
    code: code ?? this.code,
    title: title ?? this.title,
    sourceFile: sourceFile ?? this.sourceFile,
    durationMinutes: durationMinutes ?? this.durationMinutes,
    shuffleQuestions: shuffleQuestions ?? this.shuffleQuestions,
    shuffleAnswers: shuffleAnswers ?? this.shuffleAnswers,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    questions: questions ?? this.questions,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'code': code,
    'title': title,
    'sourceFile': sourceFile,
    'durationMinutes': durationMinutes,
    'shuffleQuestions': shuffleQuestions,
    'shuffleAnswers': shuffleAnswers,
    'status': status,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'questions': questions.map((question) => question.toJson()).toList(),
  };

  factory Exam.fromJson(Map<String, dynamic> json) => Exam(
    id: json['id'] as String,
    code: json['code'] as String,
    title: json['title'] as String,
    sourceFile: json['sourceFile'] as String,
    durationMinutes: json['durationMinutes'] as int,
    shuffleQuestions: json['shuffleQuestions'] as bool,
    shuffleAnswers: json['shuffleAnswers'] as bool,
    status: json['status'] as String,
    createdAt: DateTime.parse(json['createdAt'] as String),
    questions: (json['questions'] as List<dynamic>)
        .map((question) => ExamQuestion.fromJson(question as Map<String, dynamic>))
        .toList(),
  );

  factory Exam.fromFirestore(Map<String, dynamic> data, String documentId) {
    final normalized = Map<String, dynamic>.from(data)..['id'] = documentId;
    final createdAt = normalized['createdAt'];
    if (createdAt is DateTime) {
      normalized['createdAt'] = createdAt.toUtc().toIso8601String();
    } else if (createdAt is Map && createdAt.containsKey('_seconds')) {
      normalized['createdAt'] = DateTime.fromMillisecondsSinceEpoch(
        (createdAt['_seconds'] as int) * 1000,
        isUtc: true,
      ).toIso8601String();
    }
    return Exam.fromJson(normalized);
  }
}

class ExamValidationIssue {
  const ExamValidationIssue({
    required this.location,
    required this.type,
    required this.description,
  });

  final String location;
  final String type;
  final String description;
}
