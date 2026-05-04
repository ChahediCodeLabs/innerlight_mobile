import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:convert';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class IqResultsScreen extends StatelessWidget {
  final Map<String, dynamic> sessionData;

  const IqResultsScreen({super.key, required this.sessionData});

  @override
  Widget build(BuildContext context) {
    // Parse Gemini analysis JSON
    Map<String, dynamic> geminiData = {};
    try {
      final geminiAnalysis = sessionData['geminiAnalysis'] as String?;
      if (geminiAnalysis != null && geminiAnalysis.isNotEmpty) {
        // Remove any markdown code blocks if present
        String cleanJson = geminiAnalysis.trim();
        if (cleanJson.startsWith('```json')) {
          cleanJson = cleanJson
              .replaceFirst('```json', '')
              .replaceFirst('```', '')
              .trim();
        } else if (cleanJson.startsWith('```')) {
          cleanJson = cleanJson
              .replaceFirst('```', '')
              .replaceFirst('```', '')
              .trim();
        }
        geminiData = Map<String, dynamic>.from(json.decode(cleanJson));
      }
    } catch (e) {
      print('Error parsing Gemini analysis: $e');
    }

    // Extract data from Gemini response
    final double iq = (geminiData['iqEstimate'] ?? 100).toDouble();
    final calculatedIndices =
        geminiData['calculatedIndices'] as Map<String, dynamic>? ?? {};
    final double intelligenceIndex =
        (calculatedIndices['intelligenceIndex'] ?? 50).toDouble();
    final double concentrationIndex =
        (calculatedIndices['concentrationIndex'] ?? 50).toDouble();
    final Map<String, dynamic> subScores =
        geminiData['subScores'] as Map<String, dynamic>? ?? {};

    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.cosmicGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            'COGNITIVE PROFILE',
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildIqHeader(iq),
              const SizedBox(height: 32),
              _buildIndexComparison(intelligenceIndex, concentrationIndex),
              const SizedBox(height: 32),
              _buildGameBreakdown(subScores),
              const SizedBox(height: 32),
              _buildScientificContext(),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIqHeader(double iq) {
    return GlassCard(
      color: AppTheme.accentCyan,
      opacity: 0.15,
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Text(
            'QUOTIENT ESTIMATE',
            style: TextStyle(
              color: AppTheme.accentCyan.withOpacity(0.8),
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            iq.toStringAsFixed(0),
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 72,
              fontWeight: FontWeight.bold,
              shadows: [
                Shadow(
                  color: AppTheme.accentCyan.withOpacity(0.5),
                  blurRadius: 40,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildBellCurve(iq),
          const SizedBox(height: 16),
          Text(
            _getIqTier(iq),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'This score represents your performance across reasoning, logic, and memory modules.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBellCurve(double iq) {
    return SizedBox(
      height: 60,
      width: double.infinity,
      child: CustomPaint(painter: BellCurvePainter(iq: iq)),
    );
  }

  Widget _buildIndexComparison(double intelligence, double concentration) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'CORE INDICES',
          style: TextStyle(
            color: AppTheme.accentCyan,
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: _buildIndexCard(
                'Fluid Logic',
                intelligence,
                AppTheme.mauveBright,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildIndexCard(
                'Concentration',
                concentration,
                AppTheme.accentCyan,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildIndexCard(String label, double value, Color color) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: 12),
          Text(
            value.toStringAsFixed(0),
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value / 100,
              minHeight: 4,
              backgroundColor: color.withOpacity(0.1),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameBreakdown(Map<String, dynamic> scores) {
    final games = [
      {
        'key': 'raven',
        'label': 'Matrix Reasoning',
        'icon': Icons.grid_view_rounded,
      },
      {'key': 'fluid', 'label': 'Fluid Logic', 'icon': Icons.extension_rounded},
      {'key': 'digit', 'label': 'Digit Recall', 'icon': Icons.dialpad_rounded},
      {
        'key': 'nback',
        'label': 'N-Back Working Memory',
        'icon': Icons.psychology_rounded,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'MODULE PERFORMANCE',
          style: TextStyle(
            color: AppTheme.accentCyan,
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        ...games.map((g) {
          final score = (scores[g['key']] ?? 0.0).toDouble();
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  Icon(
                    g['icon'] as IconData,
                    color: AppTheme.accentCyan,
                    size: 20,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          g['label'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(2),
                          child: LinearProgressIndicator(
                            value: score / 100,
                            minHeight: 2,
                            backgroundColor: Colors.white.withOpacity(0.05),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppTheme.accentCyan.withOpacity(0.4),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    '${score.toStringAsFixed(0)}%',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildScientificContext() {
    return GlassCard(
      opacity: 0.05,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                color: AppTheme.accentCyan,
                size: 18,
              ),
              SizedBox(width: 8),
              Text(
                'SCORING METRIC',
                style: TextStyle(
                  color: AppTheme.accentCyan,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'The IQ Estimate is calculated using a psychometric conversion of your combined performance in fluid logic (60%) and concentration/memory (40%). This standardized scale has a mean of 100.',
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  String _getIqTier(double iq) {
    if (iq >= 130) return 'Exceptionally Gifted';
    if (iq >= 120) return 'Highly Superior';
    if (iq >= 110) return 'High Average';
    if (iq >= 90) return 'Average';
    if (iq >= 80) return 'Low Average';
    return 'Cognitive Divergent';
  }
}

class BellCurvePainter extends CustomPainter {
  final double iq;
  BellCurvePainter({required this.iq});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path();
    final width = size.width;
    final height = size.height;

    // Normal distribution approximation: y = e^(-x^2)
    for (double x = 0; x <= width; x++) {
      double normX = (x / width) * 6 - 3; // -3 to 3 sigma
      double y =
          height -
          (height *
              (1 / (1 * 2.5)) *
              (0.4 * 6.28) *
              (1 / (1 + (normX * normX)))); // simplified Lorentzian for curve
      // Actual Gaussian: height * e^(-normX^2 / 2)
      y =
          height -
          (height * (normX * normX / 9)).clamp(
            0,
            height,
          ); // ultra simple parabolic for placeholder

      // Let's use a smoother one
      double gaussian = (normX * normX) / -2;
      double yVal = (1 / (1 * 2.506)) * (2.718); // scaling
      yVal =
          height -
          (height *
              (1 / (1 + (normX * normX)))); // Lorentzian is easier to draw

      if (x == 0) {
        path.moveTo(x, yVal);
      } else {
        path.lineTo(x, yVal);
      }
    }

    canvas.drawPath(path, paint);

    // Draw user position
    final userX =
        ((iq - 100) / 30 * 0.5 + 0.5) * width; // Map 70-130 to 0-1 range
    final indicatorPaint = Paint()
      ..color = AppTheme.accentCyan
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(userX.clamp(0, width), height - 20),
      4,
      indicatorPaint,
    );

    final linePaint = Paint()
      ..color = AppTheme.accentCyan.withOpacity(0.5)
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(userX.clamp(0, width), 0),
      Offset(userX.clamp(0, width), height),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
