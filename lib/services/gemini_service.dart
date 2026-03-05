import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  static const String _apiKey = "AIzaSyDlh7i3KXrCL0iGWYk7WHOSbFoRksKotyo";
  final GenerativeModel _model;

  GeminiService() : _model = GenerativeModel(
    model: 'gemini-1.5-flash',
    apiKey: _apiKey,
  );

  Future<Map<String, dynamic>> analyzeSession({
    required String type,
    required Map<String, dynamic> testResults,
    required double personalityIndex,
    required double intelligenceIndex,
    required double concentrationIndex,
  }) async {
    String prompt = "";

    if (type == 'personality') {
      final mbti = testResults['mbti'] as Map<String, dynamic>? ?? {};
      final bigFive = (testResults['bigFive'] as Map<String, dynamic>? ?? {})['dimensions'] as Map<String, dynamic>? ?? {};
      
      prompt = '''
        Context: You are "InnerLight", a world-class psychologist.
        User Profile: MBTI: ${mbti['type']}, Big Five: O=${bigFive['O']}, C=${bigFive['C']}, E=${bigFive['E']}, A=${bigFive['A']}, N=${bigFive['N']}.
        Test Type: Comprehensive Personality Assessment.
        
        Task: Provide a JSON response with:
        1. "analysis": A deep, insightful analysis of their personality (3 sentences).
        2. "advice": 2 specific, actionable growth advices to ameliorate their personality.
        3. "motivation": 1 powerful motivational sentence for tomorrow.
        4. "notification": { "title": "...", "content": "..." } - A compelling notification for tomorrow.
        5. "tomorrow_qcm": Generate 5 psychometric questions (JSON list). Each question must have:
           - "question": string
           - "options": { "A": string, "B": string, "C": string, "D": string }
           - "weights": { "A": {"dimension": "E/I/S/N/T/F/J/P/O/C/A/H", "value": number}, ... } for each option. 
           (NOTE: Ensure weight values are small, like 0.5 to 2.0. Dimensions can be MBTI letters E, I, S, N, T, F, J, P or HEXACO/BigFive letters H, E, X, A, C, O, N)
        
        Format (Strict JSON):
        {
          "analysis": "...",
          "advice": "...",
          "motivation": "...",
          "notification": {"title": "...", "content": "..."},
          "tomorrow_qcm": [...]
        }
      ''';
    } else {
      final iq = testResults['iqEstimate'] ?? 100;
      
      prompt = '''
        Context: You are "InnerLight", a cognitive science expert.
        User Performance: Estimated IQ: $iq.
        
        Task: Provide a JSON response with:
        1. "analysis": A detailed analysis of their cognitive progress (3 sentences).
        2. "advice": 2 specific brain-training advices to ameliorate concentration and fluid intelligence.
        3. "motivation": 1 inspiring sentence about mental growth.
        4. "notification": { "title": "...", "content": "..." }.
        5. "tomorrow_games": Generate 5 cognitive game rounds (JSON list). Each round has:
           - "game_type": "N-Back" | "Raven" | "Fluid" | "DigitSpan"
           - "parameters": { "difficulty": "easy" | "medium" | "hard" }
           - "target_score_impact": number
        
        Format (Strict JSON):
        {
          "analysis": "...",
          "advice": "...",
          "motivation": "...",
          "notification": {"title": "...", "content": "..."},
          "tomorrow_games": [...]
        }
      ''';
    }

    try {
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);
      final text = response.text;
      
      if (text == null) throw Exception("Empty AI response");

      // Clean markdown and parse
      final jsonStr = text.replaceAll('```json', '').replaceAll('```', '').trim();
      return jsonDecode(jsonStr);
    } catch (e) {
      print("Error calling Gemini: $e");
      return {
        "analysis": "Processing your neural data...",
        "advice": "Consistency is key to growth.",
        "motivation": "The mind is not a vessel to be filled, but a fire to be kindled.",
        "notification": {"title": "Your Daily Insight", "content": "Open InnerLight to see your progress."},
        "tomorrow_qcm": [],
        "tomorrow_games": []
      };
    }
  }
}
