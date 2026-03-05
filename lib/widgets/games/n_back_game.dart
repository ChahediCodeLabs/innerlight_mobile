import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../glass_card.dart';
import '../glowing_button.dart';

class NBackGame extends StatefulWidget {
  final Function(double) onComplete;

  const NBackGame({super.key, required this.onComplete});

  @override
  State<NBackGame> createState() => _NBackGameState();
}

class _NBackGameState extends State<NBackGame> {
  final List<String> _characters = ['A', 'B', 'C', 'D', 'E'];
  final List<String> _sequence = [];
  int _currentIndex = 0;
  String? _currentChar;
  Timer? _timer;
  int _score = 0;
  int _totalMatchesFound = 0;
  int _totalPossibleMatches = 0;
  bool _gameActive = false;
  Color _feedbackColor = Colors.transparent;

  @override
  void initState() {
    super.initState();
    _startGame();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startGame() {
    setState(() {
      _gameActive = true;
      _score = 0;
      _totalMatchesFound = 0;
      _totalPossibleMatches = 0;
      _sequence.clear();
      _currentIndex = 0;
    });
    _generateSequence();
    _showNextChar();
  }

  void _generateSequence() {
    final random = math.Random();
    // Shortened to 10 items for a faster daily challenge experience (~8 assessment opportunities)
    for (int i = 0; i < 10; i++) {
      _sequence.add(_characters[random.nextInt(_characters.length)]);
    }
    
    // Count possible matches (N=2)
    for (int i = 2; i < _sequence.length; i++) {
      if (_sequence[i] == _sequence[i - 2]) {
        _totalPossibleMatches++;
      }
    }
    print('DEBUG: N-Back Sequence: $_sequence');
    print('DEBUG: Total possible matches: $_totalPossibleMatches');
  }

  void _showNextChar() {
    if (_currentIndex >= _sequence.length) {
      _endGame();
      return;
    }

    setState(() {
      _currentChar = _sequence[_currentIndex];
      _currentIndex++;
      _feedbackColor = Colors.transparent;
    });

    _timer = Timer(const Duration(milliseconds: 2500), () {
      if (mounted) _showNextChar();
    });
  }

  void _onMatchPressed() {
    if (!_gameActive || _currentIndex < 3) return;

    // Check if it's a match with N=2
    if (_sequence[_currentIndex - 1] == _sequence[_currentIndex - 3]) {
      setState(() {
        _score++;
        _totalMatchesFound++;
        _feedbackColor = Colors.greenAccent.withOpacity(0.3);
      });
    } else {
      setState(() {
        _feedbackColor = Colors.redAccent.withOpacity(0.3);
      });
    }
    
    // Clear feedback after a short delay
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) setState(() => _feedbackColor = Colors.transparent);
    });
  }

  void _endGame() {
    _timer?.cancel();
    setState(() => _gameActive = false);
    
    // Calculate accuracy
    final finalScore = _totalPossibleMatches > 0 
        ? (_totalMatchesFound / _totalPossibleMatches) * 100 
        : 100.0;
    widget.onComplete(finalScore);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.cosmicGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text('N-Back Training (N=2)', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        body: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          color: _feedbackColor,
          child: Column(
            children: [
              // Progress and Score Header
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildHeaderStat('PROGRESS', '$_currentIndex/${_sequence.length}'),
                    _buildHeaderStat('SCORE', '$_score'),
                  ],
                ),
              ),
              
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Large character display
                        GlassCard(
                          borderRadius: 40,
                          blur: 20,
                          opacity: 0.1,
                          padding: const EdgeInsets.all(60),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 400),
                            transitionBuilder: (Widget child, Animation<double> animation) {
                              return ScaleTransition(scale: animation, child: FadeTransition(opacity: animation, child: child));
                            },
                            child: Text(
                              _currentChar ?? '',
                              key: ValueKey(_currentChar),
                              style: const TextStyle(
                                fontSize: 120,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: AppTheme.mauveBright,
                                    blurRadius: 30,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 60),
                        
                        // Action Button
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40.0),
                          child: GlowingButton(
                            text: 'MATCH',
                            onPressed: _onMatchPressed,
                            gradient: const LinearGradient(
                              colors: [AppTheme.violetDeep, AppTheme.mauveBright],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Press when current char matches N=2 ago',
                          style: TextStyle(color: Colors.white38, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppTheme.accentCyan, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
        ),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
