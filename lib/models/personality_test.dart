import 'personality_questions_data.dart';

class PersonalityQuestion {
  final int id;
  final String question;
  final List<String> options;
  final Map<String, Map<String, double>>
  weights; // option -> dimension -> weight
  final Map<String, String>? localizedQuestion;
  final Map<String, List<String>>? localizedOptions;

  const PersonalityQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.weights,
    this.localizedQuestion,
    this.localizedOptions,
  });

  String getQuestion(String locale) {
    return localizedQuestion?[locale] ?? question;
  }

  List<String> getOptions(String locale) {
    return localizedOptions?[locale] ?? options;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'options': options,
      'weights': weights,
      'localizedQuestion': localizedQuestion,
      'localizedOptions': localizedOptions,
    };
  }

  factory PersonalityQuestion.fromJson(Map<String, dynamic> json) {
    return PersonalityQuestion(
      id: json['id'],
      question: json['question'],
      options: List<String>.from(json['options']),
      weights: (json['weights'] as Map<dynamic, dynamic>).map(
        (k, v) => MapEntry(
          k.toString(),
          (v as Map<dynamic, dynamic>).map(
            (ik, iv) => MapEntry(ik.toString(), (iv as num).toDouble()),
          ),
        ),
      ),
      localizedQuestion: json['localizedQuestion'] != null
          ? Map<String, String>.from(json['localizedQuestion'])
          : null,
      localizedOptions: json['localizedOptions'] != null
          ? (json['localizedOptions'] as Map<dynamic, dynamic>).map(
              (k, v) => MapEntry(k.toString(), List<String>.from(v)),
            )
          : null,
    );
  }
}

class PersonalityTestResult {
  final MBTIResult mbti;
  final HEXACOResult hexaco;
  final BigFiveResult bigFive;
  final Map<String, double> rawWeights; // Persistent raw sums across dimensions
  final double overallScore;

  PersonalityTestResult({
    required this.mbti,
    required this.hexaco,
    required this.bigFive,
    required this.rawWeights,
    required this.overallScore,
  });

  Map<String, dynamic> toMap() {
    return {
      'mbti': mbti.toMap(),
      'hexaco': hexaco.toMap(),
      'bigFive': bigFive.toMap(),
      'rawWeights': rawWeights,
      'overallScore': overallScore,
    };
  }
}

class MBTIResult {
  final String type; // 16 types: INTJ, ENFP, etc.
  final Map<String, double> dimensions; // E/I, S/N, T/F, J/P

  MBTIResult({required this.type, required this.dimensions});

  Map<String, dynamic> toMap() => {'type': type, 'dimensions': dimensions};
}

class HEXACOResult {
  final Map<String, double> dimensions; // H, E, X, A, C, O

  HEXACOResult({required this.dimensions});

  Map<String, dynamic> toMap() => dimensions;
}

class BigFiveResult {
  final Map<String, double> dimensions; // O, C, E, A, N

  BigFiveResult({required this.dimensions});

  Map<String, dynamic> toMap() => dimensions;
}

class PersonalityTest {
  static List<PersonalityQuestion> get questions => hundredQuestions;

  static PersonalityTestResult calculateResult(
    Map<int, String> answers, [
    List<PersonalityQuestion>? customQuestions,
  ]) {
    final activeQuestions = customQuestions ?? questions;

    // Initialize raw scores
    Map<String, double> rawMbtiScores = {
      'E': 0.0,
      'I': 0.0,
      'S': 0.0,
      'N': 0.0,
      'T': 0.0,
      'F': 0.0,
      'J': 0.0,
      'P': 0.0,
    };
    Map<String, double> rawHexacoScores = {
      'H': 0.0,
      'E': 0.0,
      'X': 0.0,
      'A': 0.0,
      'C': 0.0,
      'O': 0.0,
    };
    Map<String, double> rawBigFiveScores = {
      'O': 0.0,
      'C': 0.0,
      'E': 0.0,
      'A': 0.0,
      'N': 0.0,
    };
    Map<String, double> allRawWeights = {};

    print('DEBUG: Calculating results for ${answers.length} answers');
    for (int questionId in answers.keys) {
      String answer = answers[questionId]!;
      PersonalityQuestion question = activeQuestions.firstWhere(
        (q) => q.id == questionId,
        orElse: () => activeQuestions[0],
      );

      Map<String, double> weights = question.weights[answer] ?? {};

      // Add weights to each dimension system
      weights.forEach((dimension, weight) {
        // Track for persistence
        allRawWeights[dimension] = (allRawWeights[dimension] ?? 0.0) + weight;

        // Route to specific model buckets
        if (dimension.startsWith('BF_')) {
          String key = dimension.replaceFirst('BF_', '');
          if (rawBigFiveScores.containsKey(key)) {
            rawBigFiveScores[key] = rawBigFiveScores[key]! + weight;
          }
        } else if (dimension.startsWith('HX_')) {
          String key = dimension.replaceFirst('HX_', '');
          if (rawHexacoScores.containsKey(key)) {
            rawHexacoScores[key] = rawHexacoScores[key]! + weight;
          }
        } else if (dimension == 'H' || dimension == 'X') {
          rawHexacoScores[dimension] = rawHexacoScores[dimension]! + weight;
        } else if (rawMbtiScores.containsKey(dimension)) {
          rawMbtiScores[dimension] = rawMbtiScores[dimension]! + weight;
        }
      });
    }

    // Capture combined raw weights for persistence (MBTI types + others)
    Map<String, double> rawWeightsMap = Map.from(allRawWeights);

    // Normalize to 0-100 scale (Assuming theoretical range -10 to +10 for a 5-question test)
    // Actually, with cumulative 100 questions, weights can grow large.
    // But a single session is 5 questions. Max weight per Q is usually ~2.0.
    // So range is -10 to +10 per session approx.
    double normalize(double val) => ((val + 10) / 20 * 100).clamp(0, 100);

    Map<String, double> mbtiScores = rawMbtiScores.map(
      (k, v) => MapEntry(k, normalize(v)),
    );
    Map<String, double> hexacoScores = rawHexacoScores.map(
      (k, v) => MapEntry(k, normalize(v)),
    );
    Map<String, double> bigFiveScores = rawBigFiveScores.map(
      (k, v) => MapEntry(k, normalize(v)),
    );

    // Calculate MBTI type
    String mbtiType =
        (mbtiScores['E']! >= mbtiScores['I']! ? 'E' : 'I') +
        (mbtiScores['S']! >= mbtiScores['N']! ? 'S' : 'N') +
        (mbtiScores['T']! >= mbtiScores['F']! ? 'T' : 'F') +
        (mbtiScores['J']! >= mbtiScores['P']! ? 'J' : 'P');

    // Calculate overall score (average of Big Five dimensions)
    double overallScore = bigFiveScores.values.reduce((a, b) => a + b) / 5;

    return PersonalityTestResult(
      mbti: MBTIResult(type: mbtiType, dimensions: mbtiScores),
      hexaco: HEXACOResult(dimensions: hexacoScores),
      bigFive: BigFiveResult(dimensions: bigFiveScores),
      rawWeights: rawWeightsMap,
      overallScore: overallScore,
    );
  }
}
