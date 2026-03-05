import 'package:cloud_firestore/cloud_firestore.dart';

class DailyHabit {
  final String id;
  final String title;
  final String description;
  final String category; // 'personality' or 'intelligence'
  final List<String> tags;
  final DateTime createdAt;
  final DateTime? completedAt;
  final bool isCompleted;

  DailyHabit({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.tags = const [],
    required this.createdAt,
    this.completedAt,
    this.isCompleted = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'tags': tags,
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'isCompleted': isCompleted,
    };
  }

  factory DailyHabit.fromMap(Map<String, dynamic> map) {
    return DailyHabit(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? 'personality',
      tags: List<String>.from(map['tags'] ?? []),
      createdAt: _parseDateTime(map['createdAt'], DateTime.now())!,
      completedAt: _parseDateTime(map['completedAt']),
      isCompleted: map['isCompleted'] ?? false,
    );
  }

  static DateTime? _parseDateTime(dynamic value, [DateTime? defaultValue]) {
    if (value == null) return defaultValue;
    if (value is Timestamp) {
      return value.toDate();
    }
    if (value is String) {
      try {
        return DateTime.parse(value);
      } catch (e) {
        return defaultValue;
      }
    }
    return defaultValue;
  }

  DailyHabit copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? completedAt,
    bool? isCompleted,
  }) {
    return DailyHabit(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class DailyHabitTracker {
  final String id;
  final String uid;
  final String type; // 'personality' or 'intelligence'
  final DateTime createdAt;
  final List<DailyHabit> habits;
  final String? sourceTestSessionId;

  DailyHabitTracker({
    required this.id,
    required this.uid,
    required this.type,
    required this.createdAt,
    this.habits = const [],
    this.sourceTestSessionId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'uid': uid,
      'type': type,
      'createdAt': createdAt.toIso8601String(),
      'habits': habits.map((h) => h.toMap()).toList(),
      'sourceTestSessionId': sourceTestSessionId,
    };
  }

  factory DailyHabitTracker.fromMap(Map<String, dynamic> map) {
    return DailyHabitTracker(
      id: map['id'] ?? '',
      uid: map['uid'] ?? '',
      type: map['type'] ?? 'personality',
      createdAt: _parseDateTime(map['createdAt'], DateTime.now())!,
      habits: (map['habits'] as List<dynamic>?)?.map((h) => DailyHabit.fromMap(h as Map<String, dynamic>)).toList() ?? [],
      sourceTestSessionId: map['sourceTestSessionId'],
    );
  }

  static DateTime? _parseDateTime(dynamic value, [DateTime? defaultValue]) {
    if (value == null) return defaultValue;
    if (value is Timestamp) {
      return value.toDate();
    }
    if (value is String) {
      try {
        return DateTime.parse(value);
      } catch (e) {
        return defaultValue;
      }
    }
    return defaultValue;
  }

  DailyHabitTracker copyWith({
    String? id,
    String? uid,
    String? type,
    DateTime? createdAt,
    List<DailyHabit>? habits,
    String? sourceTestSessionId,
  }) {
    return DailyHabitTracker(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      habits: habits ?? this.habits,
      sourceTestSessionId: sourceTestSessionId ?? this.sourceTestSessionId,
    );
  }
}
