import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/glowing_button.dart';
import 'mbti_results_screen.dart';
import 'iq_results_screen.dart';

class LoadingResultsScreen extends StatefulWidget {
  final String testType;
  final String sessionId;
  final String uid;

  const LoadingResultsScreen({
    super.key,
    required this.testType,
    required this.sessionId,
    required this.uid,
  });

  @override
  State<LoadingResultsScreen> createState() => _LoadingResultsScreenState();
}

class _LoadingResultsScreenState extends State<LoadingResultsScreen> {
  @override
  void initState() {
    super.initState();
    _pollForResults();
  }

  Future<void> _pollForResults() async {
    final firestoreService = FirestoreService();
    try {
      // Small delay for UI smoothness
      await Future.delayed(const Duration(seconds: 1));
      
      final session = await firestoreService.getSessionAnalysis(widget.uid, widget.sessionId);
      if (session != null && mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) {
              if (widget.testType == 'personality') {
                return MbtiResultsScreen(sessionData: session);
              } else {
                return IqResultsScreen(sessionData: session);
              }
            },
          ),
        );
      }
    } catch (e) {
      print('Error: $e');
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.cosmicGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(40.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  width: 80,
                  height: 80,
                  child: CircularProgressIndicator(
                    color: AppTheme.mauveBright,
                    strokeWidth: 6,
                  ),
                ),
                const SizedBox(height: 48),
                const Text(
                  'Analyzing your essence...',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Our AI is processing your cognitive patterns to generate personalized insights.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 16, height: 1.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ResultsDisplayScreen extends StatelessWidget {
  final String testType;
  final Map<String, dynamic> sessionData;

  const ResultsDisplayScreen({
    super.key,
    required this.testType,
    required this.sessionData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.cosmicGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text('${testType.toUpperCase()} ANALYSIS', style: const TextStyle(fontWeight: FontWeight.bold)),
          leading: IconButton(
            icon: const Icon(Icons.close_rounded, color: Colors.white),
            onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Scores
              if (testType == 'personality') _buildPersonalityHeader()
              else _buildIntelligenceHeader(),
              const SizedBox(height: 32),
              
              // Motivation (Big and bold)
              if (sessionData['ai_motivation'] != null) ...[
                Text(
                  sessionData['ai_motivation'],
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 32),
              ],

              _buildAISection('Deep Analysis', sessionData['ai_analysis'] ?? 'Wait...', Icons.auto_awesome_rounded),
              const SizedBox(height: 24),
              _buildAISection('Growth Strategy', sessionData['ai_advice'] ?? 'Wait...', Icons.trending_up_rounded),
              const SizedBox(height: 32),
              
              const Text(
                'PREPARING YOUR TOMORROW',
                style: TextStyle(color: AppTheme.accentCyan, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.5),
              ),
              const SizedBox(height: 16),
              
              _buildTomorrowTeaser(),
              
              const SizedBox(height: 48),
              GlowingButton(
                text: 'RETURN TO UNIVERSE',
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTomorrowTeaser() {
    final bool hasQcm = sessionData['ai_tomorrow_qcm'] != null && (sessionData['ai_tomorrow_qcm'] as List).isNotEmpty;
    return GlassCard(
      opacity: 0.05,
      child: Row(
        children: [
          const Icon(Icons.event_note_rounded, color: Colors.white38),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              hasQcm ? '5 Personalized questions prepared for tomorrow.' : '5 Cognitive booster rounds aligned for tomorrow.',
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalityHeader() {
    final testResults = sessionData['testResults'] as Map<String, dynamic>?;
    final mbtiType = testResults?['mbtiType'] ?? '--';
    return GlassCard(
      color: AppTheme.mauveBright,
      opacity: 0.15,
      child: Column(
        children: [
          const Text('MBTI ARCHETYPE', style: TextStyle(color: AppTheme.mauveBright, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          const SizedBox(height: 12),
          Text(mbtiType, style: const TextStyle(fontSize: 56, fontWeight: FontWeight.bold, color: Colors.white, shadows: [Shadow(color: AppTheme.mauveBright, blurRadius: 20)])),
        ],
      ),
    );
  }

  Widget _buildIntelligenceHeader() {
    final testResults = sessionData['testResults'] as Map<String, dynamic>?;
    final iq = testResults?['iqEstimate'] ?? 0;
    return GlassCard(
      color: AppTheme.accentCyan,
      opacity: 0.15,
      child: Column(
        children: [
          const Text('IQ QUOTIENT', style: TextStyle(color: AppTheme.accentCyan, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          const SizedBox(height: 12),
          Text(iq.toStringAsFixed(0), style: const TextStyle(fontSize: 56, fontWeight: FontWeight.bold, color: Colors.white, shadows: [Shadow(color: AppTheme.accentCyan, blurRadius: 20)])),
        ],
      ),
    );
  }

  Widget _buildAISection(String title, String content, IconData icon) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppTheme.accentCyan, size: 24),
              const SizedBox(width: 12),
              Text(title, style: const TextStyle(color: AppTheme.accentCyan, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          Text(content, style: const TextStyle(color: Colors.white, fontSize: 15, height: 1.6)),
        ],
      ),
    );
  }

  Widget _buildPersonalityDetails() {
    final testResults = sessionData['testResults'] as Map<String, dynamic>?;
    final mbtiType = testResults?['mbtiType'] ?? 'Unknown';
    return GlassCard(
      color: AppTheme.mauveBright,
      opacity: 0.15,
      child: Column(
        children: [
          const Text('MBTI PROFILE', style: TextStyle(color: AppTheme.mauveBright, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text(mbtiType, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildIntelligenceDetails() {
    final testResults = sessionData['testResults'] as Map<String, dynamic>?;
    final iq = testResults?['iqEstimate'] ?? 0;
    return GlassCard(
      color: AppTheme.accentCyan,
      opacity: 0.15,
      child: Column(
        children: [
          const Text('IQ ESTIMATE', style: TextStyle(color: AppTheme.accentCyan, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text(iq.toStringAsFixed(0), style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white)),
        ],
      ),
    );
  }
}
