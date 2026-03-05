import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:provider/provider.dart';
import '../models/intelligence_test.dart';
import '../models/daily_habit_tracker.dart';
import '../services/firestore_service.dart';
import '../services/auth_service.dart';
import '../services/gemini_service.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/glowing_button.dart';
import '../widgets/games/n_back_game.dart';
import '../widgets/games/raven_logic_game.dart';
import 'loading_results_screen.dart';

import '../l10n/app_localizations.dart';

class IntelligenceTestScreen extends StatefulWidget {
  const IntelligenceTestScreen({super.key});

  @override
  State<IntelligenceTestScreen> createState() => _IntelligenceTestScreenState();
}

class _IntelligenceTestScreenState extends State<IntelligenceTestScreen> {
  int _currentGameIndex = 0; // 0: Raven, 1: Fluid, 2: Digit, 3: N-Back
  int _roundCount = 0;
  final int _maxRoundsPerGame = 3;
  double _totalScore = 0;
  final Map<String, dynamic> _gameResults = {
    'raven': [],
    'fluid': [],
    'digit': [],
    'nback': [],
  };
  final List<String> _gameTypeKeys = ['raven', 'fluid', 'digit', 'nback'];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _currentGameIndex = 0;
  }

  String _getGameName(BuildContext context, int index) {
    final l10n = AppLocalizations.of(context)!;
    switch (index) {
      case 0: return l10n.gameRaven;
      case 1: return l10n.gameFluid;
      case 2: return l10n.gameMemory;
      case 3: return l10n.gameNBack;
      default: return '';
    }
  }

  int _getTotalProgress() {
    return _currentGameIndex * _maxRoundsPerGame + _roundCount;
  }

  int _getTotalSteps() {
    return 4 * _maxRoundsPerGame;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.cosmicGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(l10n.intelligenceTest, style: const TextStyle(fontWeight: FontWeight.bold)),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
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
                        '${_getGameName(context, _currentGameIndex)} - ${_roundCount + 1}/$_maxRoundsPerGame',
                        style: const TextStyle(
                          color: AppTheme.accentCyan,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      Text(
                        '${((_getTotalProgress() / _getTotalSteps()) * 100).toInt()}%',
                        style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: _getTotalProgress() / _getTotalSteps(),
                      minHeight: 8,
                      backgroundColor: Colors.white.withOpacity(0.05),
                      valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.mauveBright),
                    ),
                  ),
                ],
              ),
            ),
            
            // Game Area
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: AppTheme.mauveBright),
                    )
                  : _buildGameWidget(_currentGameIndex),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameWidget(int index) {
    final roundKey = ValueKey('game_${index}_round_$_roundCount');
    
    switch (index) {
      case 0:
        return RavenLogicGame(
          key: roundKey,
          onComplete: _handleRoundComplete,
        );
      case 1:
        return FluidGame(
          key: roundKey,
          onComplete: _handleRoundComplete,
        );
      case 2:
        return DigitSpanGame(
          key: roundKey,
          onComplete: _handleRoundComplete,
        );
      case 3:
        return NBackGame(
          key: roundKey,
          onComplete: _handleRoundComplete,
        );
      default:
        return const SizedBox();
    }
  }

  void _handleRoundComplete(double score) {
    setState(() {
      _totalScore += score;
      (_gameResults[_gameTypeKeys[_currentGameIndex]] as List<dynamic>).add(score);
      _roundCount++;
      
      if (_roundCount >= _maxRoundsPerGame) {
        // Move to next game
        _roundCount = 0;
        _currentGameIndex++;
        
        if (_currentGameIndex >= 4) {
          // All games completed
          _onAllGamesFinished();
        }
      }
    });
  }

  Future<void> _onAllGamesFinished() async {
    setState(() => _isLoading = true);

    try {
      // Calculate averages for each game
      final gameAverages = <String, double>{};
      for (final key in _gameTypeKeys) {
        final scores = _gameResults[key] as List<dynamic>;
        if (scores.isNotEmpty) {
          gameAverages[key] = scores.fold<double>(0, (sum, score) => sum + (score as num).toDouble()) / scores.length;
        }
      }

      final result = IntelligenceTest.calculateResults(gameAverages);
      
      if (mounted) {
        final authService = Provider.of<AuthService>(context, listen: false);
        if (authService.currentUser != null) {
          final firestoreService = Provider.of<FirestoreService>(context, listen: false);
          final geminiService = GeminiService();
          final uid = authService.currentUser!.uid;
          
          // Prepare detailed results for storage
          final testResults = {
            'gameResults': gameAverages,
            'iqEstimate': result.iqEstimate,
            'intelligenceIndex': result.intelligenceIndex,
            'concentrationIndex': result.concentrationIndex,
            'subScores': result.subScores,
            'overallScore': result.overallScore,
          };
          
          // Save to history
          final sessionId = await firestoreService.saveDailySessionWithResults(
            uid,
            'intelligence',
            result.iqEstimate,
            testResults,
          );

          // Call Gemini API to get habit tracker
          final geminiResponse = await geminiService.analyzeIntelligenceSession(
            iqEstimate: result.iqEstimate,
            gameResults: gameAverages,
          );

          // Extract habits from Gemini response
          final habitsData = geminiResponse['daily_habits'] as List<dynamic>? ?? [];
          final habits = habitsData.map((h) {
            final habitMap = h as Map<String, dynamic>;
            return DailyHabit(
              id: habitMap['id'] ?? '',
              title: habitMap['title'] ?? '',
              description: habitMap['description'] ?? '',
              category: 'intelligence',
              tags: List<String>.from(habitMap['tags'] ?? []),
              createdAt: DateTime.now(),
            );
          }).toList();

          // Create and save habit tracker
          final habitTracker = DailyHabitTracker(
            id: 'tracker_${DateTime.now().millisecondsSinceEpoch}',
            uid: uid,
            type: 'intelligence',
            createdAt: DateTime.now(),
            habits: habits,
            sourceTestSessionId: sessionId,
          );

          await firestoreService.saveDailyHabitTracker(uid, habitTracker);

          // Update user profile
          await firestoreService.updateUserProfileFields(uid, {
            'latestIqScore': result.iqEstimate,
            'intelligenceIndex': result.intelligenceIndex,
            'concentrationIndex': result.concentrationIndex,
            'lastActiveDate': DateTime.now().toIso8601String(),
          });

          if (mounted) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => LoadingResultsScreen(
                  testType: 'intelligence',
                  sessionId: sessionId,
                  uid: uid,
                ),
              ),
            );
          }
        }
      }
    } catch (e) {
      print('Error submitting intelligence test: $e');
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

// Internal games adapted to new theme
class FluidGame extends StatefulWidget {
  final Function(double) onComplete;
  const FluidGame({super.key, required this.onComplete});

  @override
  State<FluidGame> createState() => _FluidGameState();
}

class _FluidGameState extends State<FluidGame> {
  int _currentItem = 0;
  int _correctAnswers = 0;
  String? _selectedOption;

  @override
  Widget build(BuildContext context) {
    final items = IntelligenceTest.fluidItems;
    if (_currentItem >= items.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final score = (_correctAnswers / items.length) * 100;
        widget.onComplete(score);
      });
      return const Center(child: CircularProgressIndicator(color: AppTheme.mauveBright));
    }
    final item = items[_currentItem];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          GlassCard(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'FLUID INTELLIGENCE',
                  style: TextStyle(color: AppTheme.accentCyan, fontWeight: FontWeight.bold, letterSpacing: 1.2, fontSize: 12),
                ),
                const SizedBox(height: 16),
                Text(
                  item.question,
                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, height: 1.4),
                ),
                const SizedBox(height: 24),
                ...List.generate(
                  item.options.length,
                  (index) => Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: _buildOptionButton(item.options[index], index.toString()),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          GlowingButton(
            text: 'NEXT',
            onPressed: _selectedOption != null ? _handleAnswer : () {},
          ),
        ],
      ),
    );
  }

  Widget _buildOptionButton(String option, String key) {
    final isSelected = _selectedOption == key;
    return InkWell(
      onTap: () => setState(() => _selectedOption = key),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.mauveBright.withOpacity(0.15) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppTheme.mauveBright : Colors.white.withOpacity(0.1),
            width: 2,
          ),
        ),
        child: Text(
          option,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  void _handleAnswer() {
    final items = IntelligenceTest.fluidItems;
    final item = items[_currentItem];
    if (_selectedOption == item.correctAnswer.toString()) {
      _correctAnswers++;
    }
    setState(() {
      _currentItem++;
      _selectedOption = null;
    });
  }
}

// Digit Span Game
class DigitSpanGame extends StatefulWidget {
  final Function(double) onComplete;
  const DigitSpanGame({super.key, required this.onComplete});

  @override
  State<DigitSpanGame> createState() => _DigitSpanGameState();
}

class _DigitSpanGameState extends State<DigitSpanGame> {
  late List<int> _sequence;
  int _currentIndex = 0;
  bool _isPlayingSequence = false;
  int _correctSequences = 0;
  int _level = 3;
  final int _maxLevel = 9;
  final int _attemptsPerLevel = 2;
  int _currentAttempt = 0;
  List<int> _userSequence = [];

  @override
  void initState() {
    super.initState();
    _generateSequence();
  }

  void _generateSequence() {
    final random = math.Random();
    _sequence = List.generate(_level, (_) => random.nextInt(10));
    _currentIndex = 0;
    _userSequence = [];
    _playSequence();
  }

  Future<void> _playSequence() async {
    setState(() => _isPlayingSequence = true);
    await Future.delayed(const Duration(seconds: 1));
    
    for (int i = 0; i < _sequence.length; i++) {
      await Future.delayed(const Duration(milliseconds: 600));
      // Visual feedback would go here
    }
    
    setState(() => _isPlayingSequence = false);
  }

  void _onDigitTapped(int digit) {
    if (_isPlayingSequence) return;
    
    _userSequence.add(digit);
    
    if (_userSequence.last != _sequence[_userSequence.length - 1]) {
      // Wrong digit
      _currentAttempt++;
      if (_currentAttempt >= _attemptsPerLevel) {
        _finishGame();
      } else {
        _userSequence = [];
        _playSequence();
      }
    } else if (_userSequence.length == _sequence.length) {
      // Correct sequence completed
      _correctSequences++;
      if (_level < _maxLevel) {
        _level++;
        _currentAttempt = 0;
        _generateSequence();
      } else {
        _finishGame();
      }
    }
    
    setState(() {});
  }

  void _finishGame() {
    final score = (_correctSequences / _maxLevel) * 100;
    widget.onComplete(score);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          GlassCard(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'DIGIT SPAN TEST',
                  style: TextStyle(color: AppTheme.accentCyan, fontWeight: FontWeight.bold, letterSpacing: 1.2, fontSize: 12),
                ),
                const SizedBox(height: 16),
                Text(
                  'Level: $_level / $_maxLevel',
                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                if (_isPlayingSequence)
                  const Center(
                    child: CircularProgressIndicator(color: AppTheme.mauveBright),
                  )
                else
                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    children: List.generate(10, (index) {
                      return InkWell(
                        onTap: () => _onDigitTapped(index),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppTheme.mauveBright.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppTheme.mauveBright),
                          ),
                          child: Center(
                            child: Text(
                              '$index',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
