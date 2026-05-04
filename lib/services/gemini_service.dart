import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  static String get _apiKey => dotenv.env['GEMINI_API_KEY'] ?? '';
  final GenerativeModel _model;

  GeminiService()
    : _model = GenerativeModel(
        // Set to the current supported model variant from demo (gemini-2.5-flash-lite).
        model: 'gemini-2.5-flash-lite',
        apiKey: _apiKey,
      );

  /// Send a chat message and get AI response using user's test results as context
  Future<String> sendChatMessage({
    required String userMessage,
    required Map<String, dynamic>? personalityResults,
    required Map<String, dynamic>? intelligenceResults,
  }) async {
    // Build context from user's test results
    String contextPrompt = _buildUserContextPrompt(
      personalityResults,
      intelligenceResults,
    );

    final fullPrompt =
        '''
$contextPrompt

User's question: $userMessage

Please provide a helpful, personalized response based on the user's unique profile. Be encouraging, insightful, and tailored to their cognitive and personality characteristics. Keep responses conversational and engaging.
''';

    try {
      final content = [Content.text(fullPrompt)];
      final response = await _model.generateContent(content);
      final text = response.text;

      if (text == null) throw Exception("Empty AI response");

      return text.trim();
    } catch (e) {
      print("Error calling Gemini for chat: $e");
      return "I'm sorry, I encountered an issue processing your message. Please try again.";
    }
  }

  String _buildUserContextPrompt(
    Map<String, dynamic>? personality,
    Map<String, dynamic>? intelligence,
  ) {
    String context =
        "You are InnerLight, a personal development AI assistant. ";

    if (personality != null) {
      final mbtiType = personality['mbtiType'] ?? 'Unknown';
      final bigFive = personality['bigFive'] as Map<String, dynamic>? ?? {};
      final hexaco = personality['hexaco'] as Map<String, dynamic>? ?? {};

      context +=
          '''
You have access to this user's personality profile:
- MBTI Type: $mbtiType
- Big Five Dimensions: O=${bigFive['O'] ?? 'N/A'}, C=${bigFive['C'] ?? 'N/A'}, E=${bigFive['E'] ?? 'N/A'}, A=${bigFive['A'] ?? 'N/A'}, N=${bigFive['N'] ?? 'N/A'}
- HEXACO Dimensions: H=${hexaco['H'] ?? 'N/A'}, E=${hexaco['E'] ?? 'N/A'}, X=${hexaco['X'] ?? 'N/A'}, A=${hexaco['A'] ?? 'N/A'}, C=${hexaco['C'] ?? 'N/A'}, O=${hexaco['O'] ?? 'N/A'}
''';
    }

    if (intelligence != null) {
      final iqEstimate = intelligence['iqEstimate'] ?? 'Unknown';
      final gameResults =
          intelligence['gameResults'] as Map<String, dynamic>? ?? {};

      context +=
          '''
You have access to this user's intelligence profile:
- Estimated IQ: $iqEstimate
- Cognitive Test Results: $gameResults
''';
    }

    if (personality == null && intelligence == null) {
      context +=
          "The user hasn't completed their personality or intelligence assessments yet. Encourage them to take the tests for more personalized guidance.";
    }

    return context;
  }

  /// Calculate personality test SCORES from raw answers and return detailed analysis
  /// Gemini calculates all scores, no local calculation
  Future<String> calculateAndAnalyzePersonalityTest({
    required Map<int, String> userAnswers,
    required List<dynamic> questions,
  }) async {
    // Build user answers summary
    String answersSummary = 'User Answers by Question:\n';
    userAnswers.forEach((qId, answer) {
      answersSummary += '- Q$qId: "$answer"\n';
    });

    // Build question context with options
    String questionsContext = 'Questions in the test:\n';
    for (var q in questions) {
      final question = q is Map<String, dynamic>
          ? q
          : (q as dynamic).toJson?.call() ?? {};
      final id = question['id'] ?? 'unknown';
      final text = question['question'] ?? '';
      final opts = question['options'] ?? [];
      questionsContext +=
          '- Q$id: $text\n  Options: ${(opts as List).join(" | ")}\n';
    }

    final calculationPrompt =
        '''
You are an expert psychologist analyzing personality test responses using the Big Five (OCEAN), HEXACO, and MBTI frameworks.

## TEST QUESTIONS AND USER RESPONSES:
$questionsContext

$answersSummary

## YOUR TASK:
1. Calculate raw dimension scores based on answer weights from the questions provided
2. Normalize all scores to 0-100 scale
3. Determine MBTI type based on the dimensions
4. Provide detailed interpretation of each dimension
5. Give personalized psychological insights

## HOW TO SCORE:
For each question option the user selected, identify which personality dimensions that option maps to. Sum up all the weights for each dimension across all questions. Then normalize each dimension to a 0-100 scale.

Example: If Q1 option adds {E: 2.0, O: 1.0}, and Q2 option adds {E: 1.0, C: 2.0}, then total dimension weights become {E: 3.0, O: 1.0, C: 2.0}.

## SCORING FRAMEWORK:
- Big Five dimensions: O (Openness), C (Conscientiousness), E (Extraversion), A (Agreeableness), N (Neuroticism)
- HEXACO dimensions: H (Honesty-Humility), E (Emotionality), X (eXtraversion), A (Agreeableness), C (Conscientiousness), O (Openness)
- MBTI pairs: E/I (Extraversion), S/N (Sensing), T/F (Thinking), J/P (Judging)

## EXPECTED JSON OUTPUT:
Return ONLY a valid JSON object (no markdown, no code blocks, no explanation before/after):

{
  "mbtiType": "XXXX",
  "normalizedScores": {
    "bigFive": {
      "O": 0-100,
      "C": 0-100,
      "E": 0-100,
      "A": 0-100,
      "N": 0-100
    },
    "hexaco": {
      "H": 0-100,
      "E": 0-100,
      "X": 0-100,
      "A": 0-100,
      "C": 0-100,
      "O": 0-100
    }
  },
  "personalityProfile": {
    "summary": "2-3 sentence description of their personality",
    "strengths": ["strength1", "strength2", "strength3", "strength4", "strength5"],
    "challengeAreas": ["challenge1", "challenge2", "challenge3"],
    "recommendedCommunicationStyle": "How to best interact with this person"
  },
  "dimensionAnalysis": {
    "openness": {
      "score": 0-100,
      "meaning": "What this score means",
      "implication": "How this affects their psychology"
    },
    "conscientiousness": {
      "score": 0-100,
      "meaning": "What this score means",
      "implication": "How this affects their psychology"
    },
    "extraversion": {
      "score": 0-100,
      "meaning": "What this score means",
      "implication": "How this affects their psychology"
    },
    "agreeableness": {
      "score": 0-100,
      "meaning": "What this score means",
      "implication": "How this affects their psychology"
    },
    "neuroticism": {
      "score": 0-100,
      "meaning": "What this score means",
      "implication": "How this affects their psychology"
    }
  },
  "hexacoInsights": {
    "honestyHumility": {
      "score": 0-100,
      "meaning": "Their ethical foundation"
    },
    "emotionality": {
      "score": 0-100,
      "meaning": "Their emotional sensitivity"
    }
  },
  "psychologicalCounselingInsights": {
    "recommendedApproach": "Adlerian counseling recommendation",
    "adaptiveStrategies": ["strategy1", "strategy2", "strategy3"],
    "growthAreas": ["area1", "area2"],
    "personalDevelopmentPath": "Guidance for growth"
  },
  "testReliability": "Assessment of result consistency"
}

CRITICAL: Return ONLY valid JSON (no explanation, no markdown blocks).
''';

    try {
      final content = [Content.text(calculationPrompt)];
      final response = await _model.generateContent(content);
      final text = response.text;

      if (text == null) throw Exception("Empty AI response");

      return text.trim();
    } catch (e) {
      print("Error calculating personality test: $e");
      return '{"error": "Failed to calculate personality test"}';
    }
  }

  /// Calculate intelligence test SCORES from raw game results and return detailed analysis
  /// Gemini calculates all indices and IQ, no local calculation
  Future<String> calculateAndAnalyzeIntelligenceTest({
    required Map<String, double> gameScores,
  }) async {
    final ravenScore = gameScores['raven'] ?? 50.0;
    final fluidScore = gameScores['fluid'] ?? 50.0;
    final digitScore = gameScores['digit'] ?? 50.0;
    final nbackScore = gameScores['nback'] ?? 50.0;

    final calculationPrompt =
        '''
You are an expert cognitive psychologist analyzing intelligence test performance.

## RAW TEST SCORES (0-100):
- Raven Logic (Abstract Reasoning): $ravenScore
- Fluid Intelligence (Pattern Learning): $fluidScore
- Digit Span (Working Memory): $digitScore
- N-Back (Attention & Focus): $nbackScore

## YOUR TASK:
1. Calculate composite indices from individual scores
2. Estimate IQ based on combined performance
3. Provide detailed cognitive profile interpretation
4. Return ALL data in the JSON format below

## SCORING LOGIC:
- Intelligence Index = (Raven + Fluid) / 2 - measures reasoning/abstract thinking
- Concentration Index = (Digit Span + N-Back) / 2 - measures working memory & focus
- Overall Cognitive Score = (Intelligence Index × 0.6) + (Concentration Index × 0.4)
- IQ Estimate = 85 + (Overall Score × 0.30), clamped to 70-140 range

Example: If Raven=80, Fluid=75, Digit=70, N-Back=65:
- Intelligence Index = (80+75)/2 = 77.5
- Concentration Index = (70+65)/2 = 67.5
- Overall = (77.5×0.6) + (67.5×0.4) = 46.5 + 27 = 73.5
- IQ = 85 + (73.5×0.3) = 85 + 22.05 = 107.05

## EXPECTED JSON OUTPUT:
Return ONLY a valid JSON object (no markdown, no code blocks, no explanation):

{
  "subScores": {
    "raven": $ravenScore,
    "fluid": $fluidScore,
    "digit": $digitScore,
    "nback": $nbackScore
  },
  "calculatedIndices": {
    "intelligenceIndex": 0-100,
    "concentrationIndex": 0-100,
    "overallCognitiveScore": 0-100
  },
  "iqEstimate": 70-140,
  "cognitiveProfile": {
    "summary": "2-3 sentence overview of cognitive strengths",
    "strengths": ["strength1", "strength2", "strength3"],
    "developmentAreas": ["area1", "area2"],
    "recommendedLearningStyle": "How they learn best"
  },
  "intelligenceIndex": {
    "score": 0-100,
    "meaning": "What this indicates about reasoning ability",
    "implication": "How this affects problem-solving"
  },
  "concentrationIndex": {
    "score": 0-100,
    "meaning": "What this indicates about focus",
    "implication": "How this affects multi-step tasks"
  },
  "cognitiveComponentAnalysis": {
    "abstractReasoning": {
      "score": $ravenScore,
      "meaning": "Ability to recognize visual patterns",
      "strength": "How to leverage this"
    },
    "fluidIntelligence": {
      "score": $fluidScore,
      "meaning": "Capacity to learn new information",
      "strength": "How to use this for growth"
    },
    "workingMemory": {
      "score": $digitScore,
      "meaning": "Ability to hold info mentally",
      "strength": "What tasks they excel at"
    },
    "attention": {
      "score": $nbackScore,
      "meaning": "Sustained focus capability",
      "strength": "How to optimize them"
    }
  },
  "cognitiveDevelopmentPath": {
    "areasToChallenge": ["challenge1", "challenge2"],
    "practiceRecommendations": ["activity1", "activity2", "activity3"],
    "optimalLearningEnvironment": "Ideal setup description",
    "careerPathAlignment": "Types of roles that fit their profile"
  },
  "testReliability": "Confidence level in assessment"
}

CRITICAL: Return ONLY valid JSON (no explanation, no markdown blocks).
''';

    try {
      final content = [Content.text(calculationPrompt)];
      final response = await _model.generateContent(content);
      final text = response.text;

      if (text == null) throw Exception("Empty AI response");

      return text.trim();
    } catch (e) {
      print("Error calculating intelligence test: $e");
      return '{"error": "Failed to calculate intelligence test"}';
    }
  }
}
