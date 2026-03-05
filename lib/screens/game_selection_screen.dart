import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import 'intelligence_test_screen.dart';

class GameSelectionScreen extends StatelessWidget {
  const GameSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.cosmicGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text('Training Selection', style: TextStyle(fontWeight: FontWeight.bold)),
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
              const Text(
                'COGNITIVE BOOSTERS',
                style: TextStyle(
                  color: AppTheme.accentCyan,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Select a game to challenge your mind',
                style: TextStyle(color: AppTheme.textSecondary, fontSize: 16),
              ),
              const SizedBox(height: 32),
              
              _buildGameOption(
                context,
                title: 'N-Back',
                subtitle: 'Working Memory',
                icon: Icons.psychology_rounded,
                color: AppTheme.mauveBright,
                gameIndex: 3,
              ),
              const SizedBox(height: 20),
              _buildGameOption(
                context,
                title: 'Raven\'s Matrices',
                subtitle: 'Fluid Intelligence',
                icon: Icons.grid_view_rounded,
                color: AppTheme.accentCyan,
                gameIndex: 0,
              ),
              const SizedBox(height: 20),
              _buildGameOption(
                context,
                title: 'Fluid Reasoning',
                subtitle: 'Logic & Problem Solving',
                icon: Icons.extension_rounded,
                color: Colors.orangeAccent,
                gameIndex: 1,
              ),
              const SizedBox(height: 20),
              _buildGameOption(
                context,
                title: 'Digit Span',
                subtitle: 'Short-term Recall',
                icon: Icons.dialpad_rounded,
                color: Colors.greenAccent,
                gameIndex: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGameOption(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required int gameIndex,
  }) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: () {
          // Navigate to IntelligenceTestScreen with specific initial game
          // We might need to modify IntelligenceTestScreen to accept an initial game index
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => IntelligenceTestScreen(initialGame: gameIndex),
            ),
          );
        },
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: color.withOpacity(0.3)),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.play_circle_fill_rounded, color: Colors.white30, size: 32),
            ],
          ),
        ),
      ),
    );
  }
}
