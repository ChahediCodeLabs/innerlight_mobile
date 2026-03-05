import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:provider/provider.dart';
import '../models/intelligence_test.dart';
import '../services/firestore_service.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/glowing_button.dart';
import '../widgets/games/n_back_game.dart';
import '../widgets/games/raven_logic_game.dart';
import 'loading_results_screen.dart';

import '../l10n/app_localizations.dart';

class IntelligenceTestScreen extends StatefulWidget {
  final int? initialGame;
  const IntelligenceTestScreen({super.key, this.initialGame});

  @override
  State<IntelligenceTestScreen> createState() => _IntelligenceTestScreenState();
}

class _IntelligenceTestScreenState extends State<IntelligenceTestScreen> {
  late int _selectedGameIndex;
  int _roundCount = 0;
  final int _maxRounds = 5;
  double _totalScore = 0;
  final Map<String, dynamic> _gameResults = {};
  final List<String> _gameTypeKeys = ['raven', 'fluid', 'digit', 'nback'];

  @override
  void initState() {
    super.initState();
    _selectedGameIndex = widget.initialGame ?? math.Random().nextInt(4);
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
                        l10n.dailyChallenge.toUpperCase(),
                        style: const TextStyle(
                          color: AppTheme.accentCyan,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      Text(
                        _getGameName(context, _selectedGameIndex),
                        style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: 1.0,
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
              child: _buildGameWidget(_selectedGameIndex),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameWidget(int index) {
    // Generate a unique key for each round to force rebuild with new random parameters
    final roundKey = ValueKey('game_${index}_round_$_roundCount');
    
    switch (index) {
      case 0:
        return RavenLogicGame(
          key: roundKey,
          onComplete: _handleRoundComplete,
        );
      case 1:
        // Use FluidDynamicsGame if it exists, otherwise NBack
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
      _roundCount++;
      
      if (_roundCount >= _maxRounds) {
        _onAllRoundsFinished();
      }
    });
  }

  void _onAllRoundsFinished() async {
    final averageScore = _totalScore / _maxRounds;
    _gameResults[_gameTypeKeys[_selectedGameIndex]] = averageScore;
    _submitAllResults();
  }

  void _completeAndSubmit(String gameType, double score) {
    _gameResults[gameType] = score;
    _submitAllResults();
  }

  void _submitAllResults() {
    final result = IntelligenceTest.calculateResults(_gameResults);
    if (mounted) {
      final authService = Provider.of<AuthService>(context, listen: false);
      if (authService.currentUser != null) {
        final firestoreService = Provider.of<FirestoreService>(context, listen: false);
        final uid = authService.currentUser!.uid;
        
        // Prepare detailed results for storage
        final testResults = {
          'gameResults': _gameResults,
          'iqEstimate': result.iqEstimate,
          'intelligenceIndex': result.intelligenceIndex,
          'concentrationIndex': result.concentrationIndex,
          'subScores': result.subScores,
          'overallScore': result.overallScore,
        };
        
        // Save to history and update profile summary
        firestoreService.saveDailySessionWithResults(uid, 'intelligence', result.iqEstimate, testResults).then((sessionId) {
          firestoreService.updateUserProfileFields(uid, {
            'latestIqScore': result.iqEstimate,
            'intelligenceIndex': result.intelligenceIndex,
            'concentrationIndex': result.concentrationIndex,
            'lastActiveDate': DateTime.now().toIso8601String(),
          }).then((_) {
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
          });
        });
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
    if (_currentItem >= items.length) return const Center(child: CircularProgressIndicator(color: AppTheme.mauveBright));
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
                const SizedBox(height: 32),
                ...List.generate(item.options.length, (index) => _buildOption(item.options[index])),
              ],
            ),
          ),
          const SizedBox(height: 48),
          if (_selectedOption != null)
            GlowingButton(
              text: 'CONFIRMER',
              onPressed: () {
                if (_selectedOption == item.correctAnswer) _correctAnswers++;
                setState(() {
                  _currentItem++;
                  _selectedOption = null;
                });
                if (_currentItem >= items.length) {
                  final finalScore = (_correctAnswers / items.length) * 100;
                  print('DEBUG: Fluid Game Complete. Score: $_correctAnswers/${items.length} ($finalScore%)');
                  widget.onComplete(finalScore);
                }
              },
            ),
        ],
      ),
    );
  }

  Widget _buildOption(String option) {
    bool isSelected = _selectedOption == option;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: () => setState(() => _selectedOption = option),
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.mauveBright.withOpacity(0.15) : Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isSelected ? AppTheme.mauveBright : Colors.white12, width: 2),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  option,
                  style: TextStyle(color: isSelected ? Colors.white : Colors.white70, fontSize: 15),
                ),
              ),
              if (isSelected) const Icon(Icons.check_circle_rounded, color: AppTheme.mauveBright, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class DigitSpanGame extends StatefulWidget {
  final Function(double) onComplete;
  const DigitSpanGame({super.key, required this.onComplete});

  @override
  State<DigitSpanGame> createState() => _DigitSpanGameState();
}

class _DigitSpanGameState extends State<DigitSpanGame> {
  int _currentLevel = 0;
  int _correctAnswers = 0;
  int _roundCount = 0;
  final int _maxRounds = 5;
  bool _showingDigits = false;
  final List<String> _userInput = [];

  void _startDisplay() {
    setState(() {
      _showingDigits = true;
      _userInput.clear();
    });
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showingDigits = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final sequences = IntelligenceTest.digitSequences;
    if (_currentLevel >= sequences.length) return const Center(child: CircularProgressIndicator(color: AppTheme.mauveBright));
    final sequence = sequences[_currentLevel];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          GlassCard(
            padding: const EdgeInsets.all(32),
            child: Column(
              children: [
                Text(
                  'MEMORY SPAN: ${sequence.type.toUpperCase()}',
                  style: const TextStyle(color: AppTheme.accentCyan, fontWeight: FontWeight.bold, letterSpacing: 1.2, fontSize: 12),
                ),
                const SizedBox(height: 40),
                if (_showingDigits)
                  Text(
                    sequence.digits,
                    style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: Colors.white, shadows: [Shadow(color: AppTheme.mauveBright, blurRadius: 20)]),
                  )
                else
                  Column(
                    children: [
                      const Text('Enter the digits in order', style: TextStyle(color: Colors.white70)),
                      const SizedBox(height: 20),
                      Text(
                        _userInput.join(' '),
                        style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: AppTheme.accentCyan),
                      ),
                      const SizedBox(height: 32),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 1.5, mainAxisSpacing: 10, crossAxisSpacing: 10),
                        itemCount: 10,
                        itemBuilder: (context, index) => _buildNumBtn(index.toString()),
                      ),
                      const SizedBox(height: 20),
                      IconButton(onPressed: () => setState(() => _userInput.clear()), icon: const Icon(Icons.backspace_rounded, color: Colors.redAccent)),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: 48),
          if (!_showingDigits && _userInput.isEmpty)
            GlowingButton(text: 'START', onPressed: _startDisplay)
          else if (!_showingDigits && _userInput.isNotEmpty)
            GlowingButton(text: 'SUBMIT', onPressed: () {
              final correctAnswer = sequence.type == 'backward' ? sequence.digitList.reversed.join(' ') : sequence.digits;
              if (_userInput.join(' ') == correctAnswer) _correctAnswers++;
              setState(() {
                _currentLevel++;
                _userInput.clear();
              });
              if (_currentLevel >= sequences.length) {
                final finalScore = (_correctAnswers / sequences.length) * 100;
                print('DEBUG: DigitSpan Game Complete. Score: $_correctAnswers/${sequences.length} ($finalScore%)');
                widget.onComplete(finalScore);
              }
            }),
        ],
      ),
    );
  }

  Widget _buildNumBtn(String val) {
    return InkWell(
      onTap: () => setState(() => _userInput.add(val)),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white12)),
        child: Center(child: Text(val, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold))),
      ),
    );
  }
}
