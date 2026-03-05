class IntelligenceTestResult {
  final double iqEstimate;
  final double intelligenceIndex; // Games A + B
  final double concentrationIndex; // Games C + D
  final Map<String, double> subScores;
  final double overallScore;

  IntelligenceTestResult({
    required this.iqEstimate,
    required this.intelligenceIndex,
    required this.concentrationIndex,
    required this.subScores,
    required this.overallScore,
  });

  Map<String, dynamic> toMap() {
    return {
      'iqEstimate': iqEstimate,
      'intelligenceIndex': intelligenceIndex,
      'concentrationIndex': concentrationIndex,
      'subScores': subScores,
      'overallScore': overallScore,
    };
  }
}

class IntelligenceTest {
  // Game A — Raisonnement abstrait (Raven-like)
  static List<RavenPuzzle> get ravenPuzzles => [
    RavenPuzzle(
      id: 1, difficulty: 1,
      matrix: [['⭐', '⭕', '⬜'], ['⭕', '⬜', '⭐'], ['⬜', '?', '⭕']],
      options: ['⭐', '⭕', '⬜', '◆'], correctAnswer: '⭐', pattern: 'Rotating sequence'
    ),
    RavenPuzzle(
      id: 2, difficulty: 2,
      matrix: [['▲', '▲', '■'], ['▲', '■', '■'], ['■', '?', '▲']],
      options: ['▲', '■', '●', '◆'], correctAnswer: '■', pattern: 'Diagonal progression'
    ),
    RavenPuzzle(
      id: 3, difficulty: 3,
      matrix: [['○', '△', '□'], ['△', '□', '○'], ['□', '?', '△']],
      options: ['○', '△', '□', '◇'], correctAnswer: '○', pattern: 'Circular permutation'
    ),
    RavenPuzzle(
      id: 4, difficulty: 4,
      matrix: [['X', 'O', 'X'], ['O', 'X', 'O'], ['X', '?', 'X']],
      options: ['X', 'O', '+', '-'], correctAnswer: 'O', pattern: 'Checkerboard pattern'
    ),
    RavenPuzzle(
      id: 5, difficulty: 5,
      matrix: [['1', '2', '3'], ['2', '3', '4'], ['3', '?', '5']],
      options: ['4', '5', '6', '3'], correctAnswer: '4', pattern: 'Numerical progression'
    ),
  ];

  // Game B — Intelligence fluide (CFIT-like)
  static List<FluidIntelligenceItem> get fluidItems => [
    FluidIntelligenceItem(id: 1, type: 'series', question: 'Complete the series: ○ △ □ ○ △ ?', options: ['○', '△', '□', '◇'], correctAnswer: '□', explanation: 'Pattern repeats every 3 items'),
    FluidIntelligenceItem(id: 2, type: 'analogy', question: '○ is to △ as □ is to ?', options: ['○', '△', '□', '◇'], correctAnswer: '◇', explanation: 'Shape transformation pattern'),
    FluidIntelligenceItem(id: 3, type: 'classification', question: 'Which doesn\'t belong: ○ △ □ ◇', options: ['○', '△', '□', '◇'], correctAnswer: '◇', explanation: 'Only diamond is a special category here'),
    FluidIntelligenceItem(id: 4, type: 'series', question: '2, 4, 8, 16, ?', options: ['20', '24', '32', '64'], correctAnswer: '32', explanation: 'Powers of 2'),
    FluidIntelligenceItem(id: 5, type: 'analogy', question: 'Hand is to Glove as Foot is to ?', options: ['Sock', 'Shoe', 'Hat', 'Pants'], correctAnswer: 'Sock', explanation: 'Direct clothing analogy'),
  ];

  // Game C — Mémoire à court terme (Digit Span)
  static List<DigitSpanSequence> get digitSequences => [
    DigitSpanSequence(level: 1, digits: '5 2 8', type: 'forward'),
    DigitSpanSequence(level: 2, digits: '7 3 9 1', type: 'forward'),
    DigitSpanSequence(level: 3, digits: '4 8 2 6 3', type: 'forward'),
    DigitSpanSequence(level: 4, digits: '9 1 5 7 2 8', type: 'forward'),
    DigitSpanSequence(level: 5, digits: '3 7 4', type: 'backward'),
  ];

  // Game D — Attention & mémoire de travail (N-Back)
  static List<NBackSequence> get nBackSequences => [
    NBackSequence(n: 1, symbols: ['A', 'B', 'A', 'C', 'C', 'D'], matches: [false, false, true, false, true, false]),
  ];

  static IntelligenceTestResult calculateResults(Map<String, dynamic> gameResults) {
    print('DEBUG: Calculating Intelligence results with: $gameResults');
    
    // We now focus on a single game session. 
    // If only one game is present, we use its score for the corresponding index.
    double ravenScore = (gameResults['raven'] ?? 50.0).toDouble(); 
    double fluidScore = (gameResults['fluid'] ?? 50.0).toDouble(); 
    double digitScore = (gameResults['digit'] ?? 50.0).toDouble(); 
    double nBackScore = (gameResults['nback'] ?? 50.0).toDouble(); 

    // Calculate indices based on what's available
    double intelligenceIndex;
    if (gameResults.containsKey('raven')) {
      intelligenceIndex = ravenScore;
    } else if (gameResults.containsKey('fluid')) {
      intelligenceIndex = fluidScore;
    } else {
      intelligenceIndex = 75.0; // Reasonable default
    }

    double concentrationIndex;
    if (gameResults.containsKey('digit')) {
      concentrationIndex = digitScore;
    } else if (gameResults.containsKey('nback')) {
      concentrationIndex = nBackScore;
    } else {
      concentrationIndex = 75.0; // Reasonable default
    }
    
    // Overall score
    double overallScore = (intelligenceIndex * 0.6) + (concentrationIndex * 0.4);
    
    // Estimate IQ
    double iqEstimate = 85 + (overallScore * 0.30); 

    Map<String, double> subScores = {
      'raven': ravenScore,
      'fluid': fluidScore,
      'digit': digitScore,
      'nback': nBackScore,
      'intelligenceIndex': intelligenceIndex,
      'concentrationIndex': concentrationIndex,
    };

    return IntelligenceTestResult(
      iqEstimate: iqEstimate.clamp(70, 140),
      intelligenceIndex: intelligenceIndex,
      concentrationIndex: concentrationIndex,
      subScores: subScores,
      overallScore: overallScore,
    );
  }
}

class RavenPuzzle {
  final int id;
  final int difficulty;
  final List<List<String>> matrix;
  final List<String> options;
  final String correctAnswer;
  final String pattern;

  RavenPuzzle({
    required this.id,
    required this.difficulty,
    required this.matrix,
    required this.options,
    required this.correctAnswer,
    required this.pattern,
  });
}

class FluidIntelligenceItem {
  final int id;
  final String type; // 'series', 'analogy', 'classification'
  final String question;
  final List<String> options;
  final String correctAnswer;
  final String explanation;

  FluidIntelligenceItem({
    required this.id,
    required this.type,
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });
}

class DigitSpanSequence {
  final int level;
  final String digits;
  final String type; // 'forward', 'backward'

  DigitSpanSequence({
    required this.level,
    required this.digits,
    required this.type,
  });

  List<String> get digitList => digits.split(' ');
}

class NBackSequence {
  final int n;
  final List<String> symbols;
  final List<bool> matches;

  NBackSequence({
    required this.n,
    required this.symbols,
    required this.matches,
  });
}
