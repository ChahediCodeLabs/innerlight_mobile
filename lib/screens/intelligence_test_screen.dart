import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:math' as math;
import 'package:provider/provider.dart';
import '../models/intelligence_test.dart';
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
  final int initialGame;
  const IntelligenceTestScreen({super.key, this.initialGame = 0});

  @override
  State<IntelligenceTestScreen> createState() => _IntelligenceTestScreenState();
}

class _IntelligenceTestScreenState extends State<IntelligenceTestScreen> {
  late int _currentGameIndex; // 0: Raven, 1: Fluid, 2: Digit, 3: N-Back
  int _roundCount = 0;
  final int _maxRoundsPerGame = 1; // one round per game
  double _totalScore = 0;
  // ...existing code...

  @override
  void initState() {
    super.initState();
    _currentGameIndex = widget.initialGame;
  }

  final Map<String, dynamic> _gameResults = {
    'raven': [],
    'fluid': [],
    'digit': [],
    'nback': [],
  };
  final List<String> _gameTypeKeys = ['raven', 'fluid', 'digit', 'nback'];
  bool _isLoading = false;

  String _getGameName(BuildContext context, int index) {
    final l10n = AppLocalizations.of(context)!;
    switch (index) {
      case 0:
        return l10n.gameRaven;
      case 1:
        return l10n.gameFluid;
      case 2:
        return l10n.gameMemory;
      case 3:
        return l10n.gameNBack;
      default:
        return '';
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
          title: Text(
            l10n.intelligenceTest,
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
                      value: _getTotalProgress() / _getTotalSteps(),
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

            // Game Area
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppTheme.mauveBright,
                      ),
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
        return RavenLogicGame(key: roundKey, onComplete: _handleRoundComplete);
      case 1:
        return FluidGame(key: roundKey, onComplete: _handleRoundComplete);
      case 2:
        return DigitSpanGame(key: roundKey, onComplete: _handleRoundComplete);
      case 3:
        return NBackGame(key: roundKey, onComplete: _handleRoundComplete);
      default:
        return const SizedBox();
    }
  }

  void _handleRoundComplete(double score) {
    setState(() {
      _totalScore += score;
      (_gameResults[_gameTypeKeys[_currentGameIndex]] as List<dynamic>).add(
        score,
      );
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
          gameAverages[key] =
              scores.fold<double>(
                0,
                (sum, score) => sum + (score as num).toDouble(),
              ) /
              scores.length;
        }
      }

      // Call Gemini to calculate IQ and indices from raw game scores
      final geminiService = GeminiService();
      late String geminiResult;
      try {
        geminiResult = await geminiService.calculateAndAnalyzeIntelligenceTest(
          gameScores: gameAverages,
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

      if (mounted) {
        final authService = Provider.of<AuthService>(context, listen: false);
        if (authService.currentUser != null) {
          final firestoreService = Provider.of<FirestoreService>(
            context,
            listen: false,
          );
          final uid = authService.currentUser!.uid;

          // Prepare data with Gemini-calculated results
          final sessionData = {
            'rawGameScores': gameAverages,
            'geminiAnalysis': geminiResult,
          };

          // Extract IQ estimate from Gemini result
          double iqEstimate = 100.0; // Default fallback
          double intelligenceIndex = 50.0;
          double concentrationIndex = 50.0;
          try {
            if (geminiResult.contains('"iqEstimate":')) {
              final startIdx = geminiResult.indexOf('"iqEstimate":') + 13;
              final endIdx = geminiResult.indexOf(',', startIdx);
              final scoreStr = geminiResult.substring(startIdx, endIdx).trim();
              iqEstimate = double.tryParse(scoreStr) ?? 100.0;
            }
            if (geminiResult.contains('"intelligenceIndex":')) {
              final match = geminiResult.indexOf(
                '"intelligenceIndex":',
                geminiResult.indexOf('"calculatedIndices"'),
              );
              if (match > 0) {
                final startIdx = match + 20;
                final endIdx = geminiResult.indexOf(',', startIdx);
                final scoreStr = geminiResult
                    .substring(startIdx, endIdx)
                    .trim();
                intelligenceIndex = double.tryParse(scoreStr) ?? 50.0;
              }
            }
            if (geminiResult.contains('"concentrationIndex":')) {
              final match = geminiResult.indexOf(
                '"concentrationIndex":',
                geminiResult.indexOf('"calculatedIndices"'),
              );
              if (match > 0) {
                final startIdx = match + 21;
                final endIdx = geminiResult.indexOf('}', startIdx);
                final scoreStr = geminiResult
                    .substring(startIdx, endIdx)
                    .trim();
                concentrationIndex = double.tryParse(scoreStr) ?? 50.0;
              }
            }
          } catch (e) {
            print('Warning: Could not extract scores from Gemini result: $e');
          }

          // Save to history
          final sessionId = await firestoreService.saveDailySessionWithResults(
            uid,
            'intelligence',
            iqEstimate,
            sessionData,
          );

          // Update user profile
          await firestoreService.updateUserProfileFields(uid, {
            'latestIqScore': iqEstimate,
            'intelligenceIndex': intelligenceIndex,
            'concentrationIndex': concentrationIndex,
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
      return const Center(
        child: CircularProgressIndicator(color: AppTheme.mauveBright),
      );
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
                  style: TextStyle(
                    color: AppTheme.accentCyan,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  item.question,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                ...List.generate(
                  item.options.length,
                  (index) => Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: _buildOptionButton(
                      item.options[index],
                      index.toString(),
                    ),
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
          color: isSelected
              ? AppTheme.mauveBright.withOpacity(0.15)
              : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? AppTheme.mauveBright
                : Colors.white.withOpacity(0.1),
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
  int _level = 3;
  final int _maxLevel = 9;
  int _correctSequences = 0;
  int _currentAttempt = 0;
  final int _attemptsPerLevel = 2;

  bool _isShowingSequence = false;
  bool _isInputPhase = false;
  bool _isForward = true;
  int _displayIndex = 0;

  List<int?> _userInput = [];

  @override
  void initState() {
    super.initState();
    _startLevel();
  }

  void _startLevel() {
    final random = math.Random();
    _sequence = List.generate(_level, (_) => random.nextInt(10));
    _isForward = random.nextBool();
    _displayIndex = 0;
    _userInput = List<int?>.filled(_sequence.length, null);
    _isShowingSequence = true;
    _isInputPhase = false;

    _playSequence();
  }

  Future<void> _playSequence() async {
    for (int i = 0; i < _sequence.length; i++) {
      setState(() => _displayIndex = i);
      await Future.delayed(const Duration(milliseconds: 900));
    }

    setState(() {
      _isShowingSequence = false;
      _isInputPhase = true;
      _displayIndex = -1;
    });
  }

  void _onDigitTapped(int digit) {
    if (!_isInputPhase) return;

    final nextPos = _userInput.indexWhere((v) => v == null);
    if (nextPos == -1) return;

    setState(() {
      _userInput[nextPos] = digit;
    });

    if (_userInput.where((v) => v != null).length == _sequence.length) {
      _evaluateInput();
    }
  }

  void _removeLastDigit() {
    if (!_isInputPhase) return;

    final lastFilled = _userInput.lastIndexWhere((v) => v != null);
    if (lastFilled >= 0) {
      setState(() {
        _userInput[lastFilled] = null;
      });
    }
  }

  void _evaluateInput() {
    final userList = _userInput.map((e) => e ?? 0).toList();
    final expected = _isForward ? _sequence : _sequence.reversed.toList();

    if (listEquals(userList, expected)) {
      _correctSequences++;
      _advanceLevel();
    } else {
      _currentAttempt++;
      if (_currentAttempt >= _attemptsPerLevel) {
        _finishGame();
      } else {
        _startLevel();
      }
    }
  }

  void _advanceLevel() {
    if (_level < _maxLevel) {
      _level++;
      _currentAttempt = 0;
      _startLevel();
    } else {
      _finishGame();
    }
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
                  style: TextStyle(
                    color: AppTheme.accentCyan,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Level: $_level / $_maxLevel',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                if (_isShowingSequence)
                  Column(
                    children: [
                      Text(
                        'MEMORIZE: ${_isForward ? 'FORWARD' : 'BACKWARD'}',
                        style: const TextStyle(
                          color: AppTheme.mauveBright,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          color: AppTheme.violetDeep.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: AppTheme.accentCyan,
                            width: 2,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '${_sequence[_displayIndex]}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Showing ${_displayIndex + 1}/${_sequence.length}',
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  )
                else if (_isInputPhase)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Re-enter sequence ${_isForward ? 'in forward order' : 'in backward order'}',
                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_sequence.length, (index) {
                          final digit = _userInput[index];
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            width: 44,
                            height: 60,
                            decoration: BoxDecoration(
                              color: AppTheme.violetDeep.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color:
                                    index ==
                                        _userInput.indexWhere((v) => v == null)
                                    ? AppTheme.accentCyan
                                    : Colors.white12,
                                width: 2,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              digit?.toString() ?? '-',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: List.generate(10, (index) {
                          return GestureDetector(
                            onTap: () => _onDigitTapped(index),
                            child: CircleAvatar(
                              radius: 28,
                              backgroundColor: AppTheme.mauveBright.withOpacity(
                                0.3,
                              ),
                              child: Text(
                                '$index',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentCyan,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _removeLastDigit,
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 10,
                          ),
                          child: Text(
                            'Delete last',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  const Center(
                    child: Text(
                      'Preparing…',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
