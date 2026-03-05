import 'package:cloud_firestore/cloud_firestore.dart';

class UserProfile {
  final String uid;
  final String email;
  final String? displayName;
  final String timezone;
  int currentStreak;
  DateTime lastActiveDate;
  double personalityIndex;
  double intelligenceIndex;
  double concentrationIndex;
  final DateTime createdAt;
  String? latestMbtResult; // e.g., "INTJ"
  double? latestIqScore; // e.g., 105.5
  Map<String, double> personalityWeights; // Cumulative raw sums
  DateTime? lastPersonalityTestDate;
  DateTime? lastIntelligenceTestDate;
  List<int> usedPersonalityQuestionIds; // Track 100 questions flow

  UserProfile({
    required this.uid,
    required this.email,
    this.displayName,
    required this.timezone,
    required this.currentStreak,
    required this.lastActiveDate,
    required this.personalityIndex,
    required this.intelligenceIndex,
    required this.concentrationIndex,
    required this.createdAt,
    this.latestMbtResult,
    this.latestIqScore,
    this.personalityWeights = const {},
    this.lastPersonalityTestDate,
    this.lastIntelligenceTestDate,
    this.usedPersonalityQuestionIds = const [],
  });

  bool isTestAvailable(String type) {
    final lastDate = type == 'personality' ? lastPersonalityTestDate : lastIntelligenceTestDate;
    if (lastDate == null) return true;
    return DateTime.now().difference(lastDate).inHours >= 24;
  }

  bool get isSessionAvailable {
    return isTestAvailable('personality') || isTestAvailable('intelligence');
  }

  /// Helper method to convert Firestore Timestamp or String to DateTime
  static DateTime? _parseDateTime(dynamic value, [DateTime? defaultValue]) {
    if (value == null) return defaultValue;
    if (value is Timestamp) {
      return value.toDate();
    }
    if (value is String) {
      try {
        return DateTime.parse(value);
      } catch (e) {
        print('Failed to parse datetime string: $value, error: $e');
        return defaultValue;
      }
    }
    return defaultValue;
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'timezone': timezone,
      'currentStreak': currentStreak,
      'lastActiveDate': lastActiveDate.toIso8601String(),
      'personalityIndex': personalityIndex,
      'intelligenceIndex': intelligenceIndex,
      'concentrationIndex': concentrationIndex,
      'usedPersonalityQuestionIds': usedPersonalityQuestionIds,
      'createdAt': createdAt.toIso8601String(),
      'latestMbtResult': latestMbtResult,
      'latestIqScore': latestIqScore,
      'personalityWeights': personalityWeights,
      'lastPersonalityTestDate': lastPersonalityTestDate?.toIso8601String(),
      'lastIntelligenceTestDate': lastIntelligenceTestDate?.toIso8601String(),
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      displayName: map['displayName'],
      timezone: map['timezone'] ?? 'UTC',
      currentStreak: map['currentStreak']?.toInt() ?? 0,
      lastActiveDate: _parseDateTime(map['lastActiveDate'], DateTime.now())!,
      personalityIndex: (map['personalityIndex'] ?? 0.0).toDouble(),
      intelligenceIndex: (map['intelligenceIndex'] ?? 0.0).toDouble(),
      concentrationIndex: (map['concentrationIndex'] ?? 0.0).toDouble(),
      usedPersonalityQuestionIds: List<int>.from(map['usedPersonalityQuestionIds'] ?? []),
      createdAt: _parseDateTime(map['createdAt'], DateTime.now())!,
      latestMbtResult: map['latestMbtResult'],
      latestIqScore: map['latestIqScore'] != null ? (map['latestIqScore'] as num).toDouble() : null,
      personalityWeights: (map['personalityWeights'] as Map<dynamic, dynamic>?)?.map(
            (k, v) => MapEntry(k.toString(), (v as num).toDouble()),
          ) ??
          {},
      lastPersonalityTestDate: _parseDateTime(map['lastPersonalityTestDate']),
      lastIntelligenceTestDate: _parseDateTime(map['lastIntelligenceTestDate']),
    );
  }

  UserProfile copyWith({
    String? uid,
    String? email,
    String? displayName,
    String? timezone,
    int? currentStreak,
    DateTime? lastActiveDate,
    double? personalityIndex,
    double? intelligenceIndex,
    double? concentrationIndex,
    DateTime? createdAt,
    String? latestMbtResult,
    double? latestIqScore,
    Map<String, double>? personalityWeights,
    DateTime? lastPersonalityTestDate,
    DateTime? lastIntelligenceTestDate,
    List<int>? usedPersonalityQuestionIds,
  }) {
    return UserProfile(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      timezone: timezone ?? this.timezone,
      currentStreak: currentStreak ?? this.currentStreak,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      personalityIndex: personalityIndex ?? this.personalityIndex,
      intelligenceIndex: intelligenceIndex ?? this.intelligenceIndex,
      concentrationIndex: concentrationIndex ?? this.concentrationIndex,
      createdAt: createdAt ?? this.createdAt,
      latestMbtResult: latestMbtResult ?? this.latestMbtResult,
      latestIqScore: latestIqScore ?? this.latestIqScore,
      personalityWeights: personalityWeights ?? this.personalityWeights,
      lastPersonalityTestDate: lastPersonalityTestDate ?? this.lastPersonalityTestDate,
      lastIntelligenceTestDate: lastIntelligenceTestDate ?? this.lastIntelligenceTestDate,
      usedPersonalityQuestionIds: usedPersonalityQuestionIds ?? this.usedPersonalityQuestionIds,
    );
  }
}
