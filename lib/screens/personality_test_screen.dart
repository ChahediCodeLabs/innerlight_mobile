import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/personality_test.dart';
import '../models/user_profile.dart';
import '../services/firestore_service.dart';
import '../services/auth_service.dart';
import '../services/gemini_service.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/glowing_button.dart';
import 'loading_results_screen.dart';

import 'dart:math' as math;
import '../l10n/app_localizations.dart';

class PersonalityTestScreen extends StatefulWidget {
  final List<dynamic>? aiQuestions;
  final UserProfile? userProfile;
  const PersonalityTestScreen({super.key, this.aiQuestions, this.userProfile});

  @override
  State<PersonalityTestScreen> createState() => _PersonalityTestScreenState();
}

class _PersonalityTestScreenState extends State<PersonalityTestScreen> {
  final PageController _pageController = PageController();
  final Map<int, String> _answers = {};
  int _currentQuestion = 0;
  late final List<String?> _selectedAnswers;
  late List<PersonalityQuestion> _questions;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  void _loadQuestions() {
    if (widget.aiQuestions != null && widget.aiQuestions!.isNotEmpty) {
      _questions = widget.aiQuestions!
          .map((q) => PersonalityQuestion.fromJson(q))
          .toList();
    } else {
      // Pick 20 arbitrary questions not used recently
      final usedIds = widget.userProfile?.usedPersonalityQuestionIds ?? [];
      final hundredQuestions = PersonalityTest.questions;

      final totalPool = hundredQuestions
          .where((q) => !usedIds.contains(q.id))
          .toList();
      final pool = totalPool.isNotEmpty ? totalPool : hundredQuestions;
      final random = math.Random();
      final selected = <PersonalityQuestion>[];
      final tempPool = List<PersonalityQuestion>.from(pool);

      for (int i = 0; i < 20 && tempPool.isNotEmpty; i++) {
        final index = random.nextInt(tempPool.length);
        selected.add(tempPool.removeAt(index));
      }
      _questions = selected;
    }
    _selectedAnswers = List<String?>.filled(
      _questions.length,
      null,
      growable: false,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final questions = _questions;

    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.cosmicGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            AppLocalizations.of(context)!.personalityTest,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Column(
          children: [
            // Progress Header
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppLocalizations.of(
                          context,
                        )!.questionOf(_currentQuestion + 1, questions.length),
                        style: const TextStyle(
                          color: AppTheme.accentCyan,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      Text(
                        '${((_currentQuestion + 1) / questions.length * 100).toInt()}%',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: (_currentQuestion + 1) / questions.length,
                      minHeight: 8,
                      backgroundColor: Colors.white.withOpacity(0.05),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.mauveBright,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Question Area
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (index) =>
                    setState(() => _currentQuestion = index),
                itemCount: _questions.length,
                itemBuilder: (context, index) {
                  final locale = Localizations.localeOf(context).languageCode;
                  final question = _questions[index];
                  final localizedText = question.getQuestion(locale);
                  final localizedOptions = question.getOptions(locale);

                  return SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 8.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GlassCard(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                localizedText,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 32),
                              ...List.generate(
                                localizedOptions.length,
                                (oIndex) => Padding(
                                  padding: const EdgeInsets.only(bottom: 16.0),
                                  child: _buildOptionButton(
                                    question,
                                    oIndex,
                                    index,
                                    localizedOptions[oIndex],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Footer Navigation
            GlassCard(
              borderRadius: 0,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Row(
                children: [
                  if (_currentQuestion > 0)
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                    ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: GlowingButton(
                      text: _currentQuestion == _questions.length - 1
                          ? AppLocalizations.of(context)!.finish
                          : AppLocalizations.of(context)!.next,
                      isLoading: _isLoading,
                      onPressed: _selectedAnswers[_currentQuestion] != null
                          ? () {
                              if (_currentQuestion < _questions.length - 1) {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              } else {
                                _submitAnswers();
                              }
                            }
                          : () {},
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionButton(
    PersonalityQuestion question,
    int optionIndex,
    int qIndex,
    String optionText,
  ) {
    final optionKey = optionIndex.toString();
    final isSelected = _selectedAnswers[qIndex] == optionKey;
    final optionLetter = String.fromCharCode(65 + optionIndex);

    return InkWell(
      onTap: () {
        setState(() {
          _selectedAnswers[qIndex] = optionKey;
          _answers[question.id] = optionKey;
        });
      },
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.mauveBright.withOpacity(0.15)
              : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? AppTheme.mauveBright
                : Colors.white.withOpacity(0.1),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppTheme.mauveBright : Colors.white12,
              ),
              child: Center(
                child: Text(
                  optionLetter,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white70,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                optionText,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white70,
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submitAnswers() async {
    setState(() => _isLoading = true);

    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      if (authService.currentUser != null) {
        final firestoreService = Provider.of<FirestoreService>(
          context,
          listen: false,
        );
        final geminiService = GeminiService();
        final uid = authService.currentUser!.uid;

        // Call Gemini to calculate scores from raw answers
        late String geminiResult;
        try {
          geminiResult = await geminiService.calculateAndAnalyzePersonalityTest(
            userAnswers: _answers,
            questions: _questions.map((q) => q.toJson()).toList(),
          );
        } catch (e) {
          print('Error getting Gemini scores: $e');
          geminiResult = '{"error": "Score calculation unavailable"}';
          if (mounted) {
            setState(() => _isLoading = false);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Error: ${e.toString()}')));
          }
          return;
        }

        // Save session with Gemini-calculated results
        // Convert int keys to String keys for Firestore compatibility
        final sessionData = {
          'rawAnswers': _answers.map((k, v) => MapEntry(k.toString(), v)),
          'geminiAnalysis': geminiResult,
        };

        // Extract overall score from Gemini result for the session score
        double overallScore = 50.0; // Default fallback
        try {
          // Try to parse JSON and extract a score
          final jsonStr = geminiResult;
          if (jsonStr.contains('"overallScore"')) {
            final startIdx = jsonStr.indexOf('"overallScore":') + 15;
            final endIdx = jsonStr.indexOf(',', startIdx);
            final scoreStr = jsonStr.substring(startIdx, endIdx).trim();
            overallScore = double.tryParse(scoreStr) ?? 50.0;
          } else if (jsonStr.contains('"iqEstimate"')) {
            final startIdx = jsonStr.indexOf('"iqEstimate":') + 13;
            final endIdx = jsonStr.indexOf(',', startIdx);
            final scoreStr = jsonStr.substring(startIdx, endIdx).trim();
            overallScore =
                (double.tryParse(scoreStr) ?? 100.0) / 2; // Normalize
          }
        } catch (e) {
          print('Warning: Could not extract score from Gemini result: $e');
        }

        final sessionId = await firestoreService.saveDailySessionWithResults(
          uid,
          'personality',
          overallScore,
          sessionData,
        );

        if (mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => LoadingResultsScreen(
                testType: 'personality',
                sessionId: sessionId,
                uid: uid,
              ),
            ),
          );
        }
      }
    } catch (e) {
      print('Error submitting personality test: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.redAccent,
          ),
        );
        setState(() => _isLoading = false);
      }
    }
  }
}
