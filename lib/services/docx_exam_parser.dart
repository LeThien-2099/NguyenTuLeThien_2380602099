import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:xml/xml.dart';

import '../models/exam.dart';

class ParsedExam {
  const ParsedExam({required this.questions, required this.issues});

  final List<ExamQuestion> questions;
  final List<ExamValidationIssue> issues;

  bool get isValid => questions.isNotEmpty && issues.isEmpty;
}

class DocxExamParser {
  static final _questionTag = RegExp(
    r'^\s*(?:(?:Câu\s*)?(\d{1,3})\s*[:.)\-]?\s*)?\[Q(?:\s*[:#]?\s*(\d{1,3}))?\]\s*(.*)$',
    caseSensitive: false,
  );
  static final _optionTag = RegExp(r'^\s*([A-D])[\.)]\s*(.*)$', caseSensitive: false);
  static final _answerTag = RegExp(
    r'^\s*\[ANS\s*:\s*([A-D])\s*\]\s*$',
    caseSensitive: false,
  );
  static final _malformedAnswerTag = RegExp(r'^\s*\[ANS\b', caseSensitive: false);

  ParsedExam parse(Uint8List bytes) {
    final archive = ZipDecoder().decodeBytes(bytes);
    final documentFile = archive.findFile('word/document.xml');
    if (documentFile == null || documentFile.isFile != true) {
      return const ParsedExam(
        questions: [],
        issues: [
          ExamValidationIssue(
            location: 'Tài liệu',
            type: 'Sai định dạng',
            description: 'Không tìm thấy nội dung Word trong file .docx.',
          ),
        ],
      );
    }

    final content = documentFile.content;
    if (content is! List<int>) {
      return const ParsedExam(
        questions: [],
        issues: [
          ExamValidationIssue(
            location: 'Tài liệu',
            type: 'Không đọc được file',
            description: 'Nội dung tài liệu Word không có định dạng hợp lệ.',
          ),
        ],
      );
    }

    final xml = XmlDocument.parse(utf8.decode(content));
    final paragraphs = xml
        .findAllElements('w:p')
        .map(
          (paragraph) => paragraph
              .findAllElements('w:t')
              .map((node) => node.innerText)
              .join(),
        )
        .map((line) => line.replaceAll('\u00a0', ' ').trim())
        .where((line) => line.isNotEmpty)
        .toList();

    return _parseParagraphs(paragraphs);
  }

  ParsedExam _parseParagraphs(List<String> paragraphs) {
    final issues = <ExamValidationIssue>[];
    final drafts = <_QuestionDraft>[];
    _QuestionDraft? current;
    var sawQuestionTag = false;

    void finishCurrent() {
      if (current == null) return;
      drafts.add(current!);
      current = null;
    }

    for (final line in paragraphs) {
      final questionMatch = _questionTag.firstMatch(line);
      if (questionMatch != null) {
        sawQuestionTag = true;
        finishCurrent();
        final explicitNumber =
            int.tryParse(questionMatch.group(1) ?? questionMatch.group(2) ?? '');
        current = _QuestionDraft(
          explicitNumber: explicitNumber,
          text: questionMatch.group(3)?.trim() ?? '',
        );
        continue;
      }

      final question = current;
      if (question == null) continue;

      final optionMatch = _optionTag.firstMatch(line);
      if (optionMatch != null) {
        final label = optionMatch.group(1)!.toUpperCase();
        if (question.options.containsKey(label)) {
          issues.add(
            ExamValidationIssue(
              location: _questionLocation(question, drafts.length),
              type: 'Trùng phương án',
              description: 'Phương án $label xuất hiện nhiều hơn một lần.',
            ),
          );
        } else {
          question.options[label] = optionMatch.group(2)?.trim() ?? '';
        }
        continue;
      }

      final answerMatch = _answerTag.firstMatch(line);
      if (answerMatch != null) {
        question.correctOptionId = answerMatch.group(1)!.toUpperCase();
        continue;
      }

      if (_malformedAnswerTag.hasMatch(line)) {
        issues.add(
          ExamValidationIssue(
            location: _questionLocation(question, drafts.length),
            type: 'Thiếu đáp án',
            description: 'Dùng tag [ANS: A], [ANS: B], [ANS: C] hoặc [ANS: D].',
          ),
        );
        continue;
      }

      if (question.options.isEmpty) {
        question.text = _appendLine(question.text, line);
      } else {
        final lastOption = question.options.keys.last;
        question.options[lastOption] = _appendLine(
          question.options[lastOption]!,
          line,
        );
      }
    }
    finishCurrent();

    if (!sawQuestionTag) {
      issues.add(
        const ExamValidationIssue(
          location: 'Tài liệu',
          type: 'Thiếu tag [Q]',
          description: 'Không tìm thấy câu hỏi nào bắt đầu bằng tag [Q].',
        ),
      );
    }

    final explicitNumbers = drafts
        .map((draft) => draft.explicitNumber)
        .whereType<int>()
        .toList();
    if (explicitNumbers.length == drafts.length && explicitNumbers.isNotEmpty) {
      for (var index = 0; index < explicitNumbers.length; index++) {
        final expected = index + 1;
        if (explicitNumbers[index] != expected) {
          issues.add(
            ExamValidationIssue(
              location: 'Câu ${explicitNumbers[index].toString().padLeft(2, '0')}',
              type: 'Sai thứ tự câu',
              description: 'Số thứ tự không liên tục; vị trí này cần là Câu $expected.',
            ),
          );
        }
      }
    }

    final questions = <ExamQuestion>[];
    final firstQuestionByText = <String, int>{};
    for (var index = 0; index < drafts.length; index++) {
      final draft = drafts[index];
      final number = draft.explicitNumber ?? index + 1;
      final location = 'Câu ${number.toString().padLeft(2, '0')}';

      if (draft.text.trim().isEmpty) {
        issues.add(
          ExamValidationIssue(
            location: location,
            type: 'Thiếu nội dung',
            description: 'Câu hỏi chưa có nội dung.',
          ),
        );
      }

      const labels = ['A', 'B', 'C', 'D'];
      for (final label in labels) {
        if (!draft.options.containsKey(label) ||
            draft.options[label]!.trim().isEmpty) {
          issues.add(
            ExamValidationIssue(
              location: location,
              type: 'Thiếu phương án',
              description: 'Câu hỏi cần có đủ bốn phương án A, B, C và D.',
            ),
          );
          break;
        }
      }

      final correctOptionId = draft.correctOptionId;
      if (correctOptionId == null || !draft.options.containsKey(correctOptionId)) {
        issues.add(
          ExamValidationIssue(
            location: location,
            type: 'Thiếu tag [ANS]',
            description:
                'Không tìm thấy đáp án đúng hợp lệ [ANS: A/B/C/D] cho câu hỏi.',
          ),
        );
      }

      final normalizedText = draft.text
          .toLowerCase()
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim();
      if (normalizedText.isNotEmpty) {
        final previousNumber = firstQuestionByText[normalizedText];
        if (previousNumber != null) {
          issues.add(
            ExamValidationIssue(
              location: location,
              type: 'Nội dung trùng lặp',
              description:
                  'Nội dung trùng với Câu ${previousNumber.toString().padLeft(2, '0')}.',
            ),
          );
        } else {
          firstQuestionByText[normalizedText] = number;
        }
      }

      questions.add(
        ExamQuestion(
          number: number,
          text: draft.text.trim(),
          options: labels
              .where((label) => draft.options.containsKey(label))
              .map(
                (label) => ExamOption(id: label, text: draft.options[label]!.trim()),
              )
              .toList(),
          correctOptionId: correctOptionId ?? '',
        ),
      );
    }

    return ParsedExam(questions: questions, issues: issues);
  }

  String _questionLocation(_QuestionDraft question, int zeroBasedIndex) {
    final number = question.explicitNumber ?? zeroBasedIndex + 1;
    return 'Câu ${number.toString().padLeft(2, '0')}';
  }

  String _appendLine(String current, String next) =>
      current.isEmpty ? next : '$current $next';
}

class _QuestionDraft {
  _QuestionDraft({required this.explicitNumber, required this.text});

  final int? explicitNumber;
  String text;
  final Map<String, String> options = {};
  String? correctOptionId;
}
