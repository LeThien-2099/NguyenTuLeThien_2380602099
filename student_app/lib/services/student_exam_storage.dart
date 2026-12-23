import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/student_exam.dart';

class StudentExamStorage {
  StudentExamStorage._();

  static const _draftPrefix = 'thpt_student_draft_';
  static const _scoresKey = 'thpt_student_latest_scores_v1';
  static const _lastSubmissionKey = 'thpt_student_last_submission_v1';

  static Future<Map<int, String>> loadDraftAnswers(String examId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('$_draftPrefix$examId');
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map(
      (key, value) => MapEntry(int.parse(key), value as String),
    );
  }

  static Future<void> saveDraftAnswers(
    String examId,
    Map<int, String> answers,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      answers.map((key, value) => MapEntry(key.toString(), value)),
    );
    await prefs.setString('$_draftPrefix$examId', encoded);
  }

  static Future<void> clearDraftAnswers(String examId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_draftPrefix$examId');
  }

  static Future<Map<String, double>> loadLatestScores() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_scoresKey);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map(
      (key, value) => MapEntry(key, (value as num).toDouble()),
    );
  }

  static Future<void> saveSubmission(ExamGradeReport report) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _lastSubmissionKey,
      jsonEncode(report.submission.toJson()),
    );
    final scores = await loadLatestScores();
    scores[report.exam.id] = report.scoreOutOfTen;
    await prefs.setString(_scoresKey, jsonEncode(scores));
    await clearDraftAnswers(report.exam.id);
  }
}
