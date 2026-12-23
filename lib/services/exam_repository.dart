import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/exam.dart';

abstract interface class ExamRepository {
  Future<List<Exam>> loadExams();

  Future<void> saveExam(Exam exam);

  factory ExamRepository.create({required bool firebaseEnabled}) {
    if (firebaseEnabled) {
      final ownerId = FirebaseAuth.instance.currentUser?.uid;
      if (ownerId == null) {
        throw StateError('A Firebase-authenticated lecturer is required.');
      }
      return FirestoreExamRepository(
        firestore: FirebaseFirestore.instance,
        ownerId: ownerId,
      );
    }
    return LocalExamRepository();
  }
}

class LocalExamRepository implements ExamRepository {
  static const _storageKey = 'eduexam_exams_v1';

  @override
  Future<List<Exam>> loadExams() async {
    final preferences = await SharedPreferences.getInstance();
    final rawExams = preferences.getStringList(_storageKey) ?? const [];
    return rawExams
        .map((raw) => Exam.fromJson(jsonDecode(raw) as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<void> saveExam(Exam exam) async {
    final preferences = await SharedPreferences.getInstance();
    final exams = await loadExams();
    final updatedExams = [
      exam,
      ...exams.where((existing) => existing.id != exam.id),
    ];
    final saved = await preferences.setStringList(
      _storageKey,
      updatedExams.map((item) => jsonEncode(item.toJson())).toList(),
    );
    if (!saved) {
      throw StateError('Không thể lưu đề thi trong trình duyệt này.');
    }
  }
}

class FirestoreExamRepository implements ExamRepository {
  FirestoreExamRepository({required this.firestore, required this.ownerId});

  final FirebaseFirestore firestore;
  final String ownerId;

  CollectionReference<Map<String, dynamic>> get _exams =>
      firestore.collection('exams');

  @override
  Future<List<Exam>> loadExams() async {
    final snapshot = await _exams.where('ownerId', isEqualTo: ownerId).get();
    final exams = snapshot.docs
        .map((document) => Exam.fromJson(document.data()))
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return exams;
  }

  @override
  Future<void> saveExam(Exam exam) async {
    await _exams.doc(exam.id).set({
      ...exam.toJson(),
      'ownerId': ownerId,
    });
  }
}
