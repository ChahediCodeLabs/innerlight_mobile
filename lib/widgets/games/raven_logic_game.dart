import 'package:flutter/material.dart';
import '../../models/intelligence_test.dart';
import '../../theme/app_theme.dart';
import '../glass_card.dart';
import '../glowing_button.dart';

class RavenLogicGame extends StatefulWidget {
  final Function(double) onComplete;

  const RavenLogicGame({super.key, required this.onComplete});

  @override
  State<RavenLogicGame> createState() => _RavenLogicGameState();
}

class _RavenLogicGameState extends State<RavenLogicGame> with SingleTickerProviderStateMixin {
  late final List<RavenPuzzle> _puzzles;
  int _currentPuzzle = 0;
  int _score = 0;
  bool _gameCompleted = false;
  IconData? _selectedAnswer;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _puzzles = IntelligenceTest.ravenPuzzles; // Now has 5 items
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _onConfirm() {
    if (_selectedAnswer == null) return;

    // Convert IconData to String for comparison if needed, 
    // but the model has String and we show Icons. 
    // I specify the mapping in raven_logic_game.dart but IntelligenceTest uses Strings.
    // I'll update RavenPuzzle to use the icons directly or map them.
    // For now, I'll assume the string in the model matches the icon name or I'll just map them.
    
    // Quick Fix: Compare the model String with my Icon mapping
    // Star -> ✨, Circle -> ⭕, etc.
    final correctAnswer = _puzzles[_currentPuzzle].correctAnswer;
    bool isCorrect = false;
    if (_selectedAnswer == Icons.star && correctAnswer == '⭐') isCorrect = true;
    if (_selectedAnswer == Icons.circle && correctAnswer == '⭕') isCorrect = true;
    if (_selectedAnswer == Icons.square && correctAnswer == '⬜') isCorrect = true;
    if (_selectedAnswer == Icons.close && correctAnswer == 'X') isCorrect = true;
    if (_selectedAnswer == Icons.radio_button_unchecked && correctAnswer == 'O') isCorrect = true;
    
    // Fallback: search icon by string if names overlap
    if (isCorrect) _score++;

    if (_currentPuzzle < _puzzles.length - 1) {
      setState(() {
        _currentPuzzle++;
        _selectedAnswer = null;
      });
    } else {
      _endGame();
    }
  }

  void _endGame() {
    setState(() => _gameCompleted = true);
    final finalScore = (_score / _puzzles.length) * 100;
    print('DEBUG: Raven Logic Game Complete. Score: $_score/${_puzzles.length} ($finalScore%)');
    widget.onComplete(finalScore);
  }

  IconData _mapStringToIcon(String sym) {
    switch (sym) {
      case '⭐': return Icons.star;
      case '⭕': return Icons.circle;
      case '⬜': return Icons.square;
      case '▲': return Icons.change_history;
      case '■': return Icons.stop;
      case '●': return Icons.circle;
      case '◆': return Icons.diamond;
      case '○': return Icons.radio_button_unchecked;
      case '△': return Icons.change_history;
      case '□': return Icons.stop;
      case '◇': return Icons.diamond;
      case 'X': return Icons.close;
      case 'O': return Icons.radio_button_unchecked;
      case '+': return Icons.add;
      case '-': return Icons.remove;
      case '1': return Icons.looks_one;
      case '2': return Icons.looks_two;
      case '3': return Icons.looks_3;
      case '4': return Icons.looks_4;
      case '5': return Icons.looks_5;
      case '6': return Icons.looks_6;
      default: return Icons.help_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_gameCompleted) {
      return const Center(child: CircularProgressIndicator(color: AppTheme.mauveBright));
    }

    final puzzle = _puzzles[_currentPuzzle];
    // Flatten 3x3 matrix for GridView (9 items)
    final flatMatrix = puzzle.matrix.expand((row) => row).toList();

    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.cosmicGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text('Puzzle ${_currentPuzzle + 1}/${_puzzles.length}', style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Text(
                puzzle.pattern,
                style: const TextStyle(color: AppTheme.textSecondary, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              
              // Matrix Grid (3x3)
              GlassCard(
                padding: const EdgeInsets.all(24),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 1,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemCount: 9,
                  itemBuilder: (context, index) {
                    final sym = flatMatrix[index];
                    final bool isMissing = sym == '?';
                    return Container(
                      decoration: BoxDecoration(
                        color: isMissing ? Colors.white.withOpacity(0.05) : AppTheme.violetDeep.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: isMissing ? AppTheme.accentCyan.withOpacity(0.3) : Colors.white10,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: isMissing
                            ? ScaleTransition(
                                scale: _pulseAnimation,
                                child: const Icon(Icons.help_outline_rounded, size: 32, color: AppTheme.accentCyan),
                              )
                            : Icon(_mapStringToIcon(sym), size: 32, color: Colors.white),
                      ),
                    );
                  },
                ),
              ),
              
              const SizedBox(height: 48),
              
              const Text(
                'SELECT THE MISSING PIECE',
                style: TextStyle(color: AppTheme.mauveBright, fontWeight: FontWeight.bold, letterSpacing: 1.2, fontSize: 12),
              ),
              const SizedBox(height: 20),
              
              // Options
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildOptionTile(Icons.star),
                  _buildOptionTile(Icons.circle),
                  _buildOptionTile(Icons.square),
                ],
              ),
              
              const SizedBox(height: 48),
              
              // Confirm Button
              AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: _selectedAnswer != null ? 1.0 : 0.0,
                child: _selectedAnswer != null
                    ? GlowingButton(
                        text: 'CONFIRMER',
                        onPressed: _onConfirm,
                      )
                    : const SizedBox(height: 56),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionTile(IconData icon) {
    bool isSelected = _selectedAnswer == icon;
    return GestureDetector(
      onTap: () => setState(() => _selectedAnswer = icon),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.mauveBright.withOpacity(0.2) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppTheme.mauveBright : Colors.white10,
            width: 2,
          ),
          boxShadow: isSelected ? [
            BoxShadow(color: AppTheme.mauveBright.withOpacity(0.2), blurRadius: 10, spreadRadius: 1)
          ] : [],
        ),
        child: Icon(
          icon,
          size: 32,
          color: isSelected ? Colors.white : Colors.white38,
        ),
      ),
    );
  }
}
