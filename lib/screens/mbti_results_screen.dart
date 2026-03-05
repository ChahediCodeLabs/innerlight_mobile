import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class MbtiResultsScreen extends StatelessWidget {
  final Map<String, dynamic> sessionData;

  const MbtiResultsScreen({super.key, required this.sessionData});

  @override
  Widget build(BuildContext context) {
    final testResults = sessionData['testResults'] as Map<String, dynamic>?;
    final mbti = testResults?['mbti'] as Map<String, dynamic>?;
    final type = mbti?['type'] ?? '--';
    final dimensions = mbti?['dimensions'] as Map<String, dynamic>? ?? {};

    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.cosmicGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text('PERSONALITY PROFILE', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTypeHeader(type),
              const SizedBox(height: 32),
              _buildDimensionBreakdown(dimensions),
              const SizedBox(height: 32),
              _buildHexacoSection(testResults?['hexaco'] as Map<String, dynamic>? ?? {}),
              const SizedBox(height: 32),
              _buildBigFiveSection(testResults?['bigFive'] as Map<String, dynamic>? ?? {}),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeHeader(String type) {
    return GlassCard(
      color: AppTheme.mauveBright,
      opacity: 0.15,
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Text(
            'YOUR ARCHETYPE',
            style: TextStyle(color: AppTheme.mauveBright.withOpacity(0.8), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2),
          ),
          const SizedBox(height: 16),
          Text(
            type,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 72,
              fontWeight: FontWeight.bold,
              shadows: [Shadow(color: AppTheme.mauveBright.withOpacity(0.5), blurRadius: 40)],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _getTypeDescription(type),
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 15, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildDimensionBreakdown(Map<String, dynamic> dimensions) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'MBTI DIMENSIONS',
          style: TextStyle(color: AppTheme.accentCyan, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.5),
        ),
        const SizedBox(height: 16),
        _buildDimensionBar('Energy', 'Introversion', 'Extroversion', dimensions['I'] ?? 50, dimensions['E'] ?? 50),
        _buildDimensionBar('Perception', 'Sensing', 'Intuition', dimensions['S'] ?? 50, dimensions['N'] ?? 50),
        _buildDimensionBar('Decision', 'Feeling', 'Thinking', dimensions['F'] ?? 50, dimensions['T'] ?? 50),
        _buildDimensionBar('Lifestyle', 'Perceiving', 'Judging', dimensions['P'] ?? 50, dimensions['J'] ?? 50),
      ],
    );
  }

  Widget _buildDimensionBar(String label, String leftLabel, String rightLabel, double leftVal, double rightVal) {
    // We normalize so they add up to 100 for the visualization
    double total = leftVal + rightVal;
    double leftPercent = (leftVal / total) * 100;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(leftLabel, style: TextStyle(color: leftPercent > 50 ? Colors.white : Colors.white38, fontSize: 12)),
              Text(rightLabel, style: TextStyle(color: leftPercent <= 50 ? Colors.white : Colors.white38, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: 1 - (leftPercent / 100), // value represents the right side
              minHeight: 8,
              backgroundColor: AppTheme.mauveBright.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.mauveBright),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHexacoSection(Map<String, dynamic> hexaco) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('HEXACO ANALYSIS', style: TextStyle(color: AppTheme.accentCyan, fontWeight: FontWeight.bold, fontSize: 12)),
          const SizedBox(height: 20),
          _buildRadarChart(hexaco),
        ],
      ),
    );
  }

  Widget _buildBigFiveSection(Map<String, dynamic> bigFive) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('BIG FIVE TRAITS', style: TextStyle(color: AppTheme.accentCyan, fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 16),
        ...bigFive.entries.map((e) => _buildTraitRow(e.key, e.value as double)),
      ],
    );
  }

  Widget _buildTraitRow(String trait, double value) {
    String fullName = {
      'O': 'Openness',
      'C': 'Conscientiousness',
      'E': 'Extraversion',
      'A': 'Agreeableness',
      'N': 'Neuroticism',
    }[trait] ?? trait;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          SizedBox(width: 120, child: Text(fullName, style: const TextStyle(color: Colors.white70, fontSize: 13))),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: value / 100,
                minHeight: 4,
                backgroundColor: Colors.white.withOpacity(0.05),
                valueColor: AlwaysStoppedAnimation<Color>(AppTheme.accentCyan.withOpacity(0.5)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text('${value.toStringAsFixed(0)}%', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildRadarChart(Map<String, dynamic> data) {
    // Simple mock visualization using bars if radar is too complex for this turn
    // or just list them nicely.
    return Column(
      children: data.entries.map((e) {
        String name = {
          'H': 'Honesty-Humility',
          'E': 'Emotionality',
          'X': 'Extraversion',
          'A': 'Agreeableness',
          'C': 'Conscientiousness',
          'O': 'Openness',
        }[e.key] ?? e.key;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(child: Text(name, style: const TextStyle(color: Colors.white60, fontSize: 12))),
              Text((e.value as double).toStringAsFixed(0), style: const TextStyle(color: AppTheme.mauveBright, fontWeight: FontWeight.bold)),
            ],
          ),
        );
      }).toList(),
    );
  }

  String _getTypeDescription(String type) {
    final descriptions = {
      'INTJ': 'The Architect: Strategic thinkers with a plan for everything.',
      'INTP': 'The Logician: Innovative inventors with an unquenchable thirst for knowledge.',
      'ENTJ': 'The Commander: Bold, imaginative and strong-willed leaders.',
      'ENTP': 'The Debater: Smart and curious thinkers who cannot resist an intellectual challenge.',
      'INFJ': 'The Advocate: Quiet and mystical, yet very inspiring and tireless idealists.',
      'INFP': 'The Mediator: Poetic, kind and altruistic people, always eager to help a good cause.',
      'ENFJ': 'The Protagonist: Charismatic and inspiring leaders, able to mesmerize their listeners.',
      'ENFP': 'The Campaigner: Enthusiastic, creative and sociable free spirits.',
      'ISTJ': 'The Logistician: Practical and fact-minded individuals, whose reliability cannot be doubted.',
      'ISFJ': 'The Defender: Very dedicated and warm protectors, always ready to defend their loved ones.',
      'ESTJ': 'The Executive: Excellent administrators, unsurpassed at managing things – or people.',
      'ESFJ': 'The Consul: Extraordinarily caring, social and popular people, always eager to help.',
      'ISTP': 'The Virtuoso: Bold and practical experimenters, masters of all kinds of tools.',
      'ISFP': 'The Adventurer: Flexible and charming artists, always ready to explore and experience something new.',
      'ESTP': 'The Entrepreneur: Smart, energetic and very perceptive people, who truly enjoy living on the edge.',
      'ESFP': 'The Entertainer: Spontaneous, energetic and enthusiastic people – life is never boring around them.',
    };
    return descriptions[type] ?? 'Unique blend of cognitive functions and behavioral traits.';
  }
}
