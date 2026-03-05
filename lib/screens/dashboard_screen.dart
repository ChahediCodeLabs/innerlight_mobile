import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/user_profile.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import 'personality_test_screen.dart';
import 'intelligence_test_screen.dart';
import 'game_selection_screen.dart';
import 'mbti_results_screen.dart';
import 'iq_results_screen.dart';
import '../l10n/app_localizations.dart';
import '../providers/language_provider.dart';
import '../widgets/language_settings_modal.dart';
import 'daily_habits_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Navigation buttons for the two main tracks
  Widget _buildTestTrackButtons(BuildContext context, UserProfile profile) {
    final l10n = AppLocalizations.of(context)!;
    final bool pAvailable = profile.isTestAvailable('personality');
    final bool iAvailable = profile.isTestAvailable('intelligence');

    return Column(
      children: [
        _buildTrackButton(
          context,
          title: l10n.personalityTest,
          subtitle: pAvailable ? l10n.discoverInnerArchetypes : l10n.lockedFor24h,
          icon: pAvailable ? Icons.auto_awesome_rounded : Icons.lock_outline_rounded,
          color: AppTheme.mauveBright,
          onTap: () async {
            if (!pAvailable) {
              _showLockMessage(context);
              return;
            }
            final firestore = context.read<FirestoreService>();
            final latest = await firestore.getLatestSession(profile.uid, 'personality');
            final aiQuestions = latest?['ai_tomorrow_qcm'] as List<dynamic>?;
            
            if (mounted) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => PersonalityTestScreen(aiQuestions: aiQuestions, userProfile: profile)));
            }
          },
        ),
        const SizedBox(height: 16),
        _buildTrackButton(
          context,
          title: l10n.intelligenceFocus,
          subtitle: iAvailable ? l10n.trainCognitiveFaculties : l10n.lockedFor24h,
          icon: iAvailable ? Icons.psychology_rounded : Icons.lock_outline_rounded,
          color: AppTheme.accentCyan,
          onTap: () {
            if (!iAvailable) {
              _showLockMessage(context);
              return;
            }
            Navigator.push(context, MaterialPageRoute(builder: (context) => const IntelligenceTestScreen()));
          },
        ),
      ],
    );
  }

  void _showLockMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Focus on integration today. New tests available in 24 hours.'),
        backgroundColor: AppTheme.mauveBright,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _buildTrackButton(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color.withOpacity(0.15), Colors.transparent],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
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
                      style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white24, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreOverview(UserProfile profile, FirestoreService firestoreService) {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        Expanded(
          child: _buildScoreCard(
            l10n.personalityIndex.toUpperCase(),
            profile.latestMbtResult ?? '--',
            AppTheme.mauveBright,
            () async {
              final latest = await firestoreService.getLatestSession(profile.uid, 'personality');
              if (latest != null && mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MbtiResultsScreen(
                      sessionData: latest,
                    ),
                  ),
                );
              }
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildScoreCard(
            l10n.intelligenceIndex.toUpperCase(),
            profile.latestIqScore != null ? profile.latestIqScore!.toStringAsFixed(0) : '--',
            AppTheme.accentCyan,
            () async {
              final latest = await firestoreService.getLatestSession(profile.uid, 'intelligence');
              if (latest != null && mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => IqResultsScreen(
                      sessionData: latest,
                    ),
                  ),
                );
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildScoreCard(String label, String value, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: GlassCard(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(color: color.withOpacity(0.8), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2),
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
                shadows: [Shadow(color: color.withOpacity(0.5), blurRadius: 20)],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNewUserPrompt() {
    return GlassCard(
      color: AppTheme.accentCyan,
      opacity: 0.1,
      child: const Column(
        children: [
          Icon(Icons.rocket_launch_rounded, color: AppTheme.accentCyan, size: 40),
          SizedBox(height: 16),
          Text(
            'Welcome', // Placeholder or add to l10n
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Your cosmic journey begins here. Start by submitting your first personality test or cognitive training session.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 14, height: 1.5),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final firestoreService = Provider.of<FirestoreService>(context);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.cosmicGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: StreamBuilder<UserProfile>(
          stream: firestoreService.getUserStream(authService.currentUser!.uid),
          builder: (context, snapshot) {
            final String uid = authService.currentUser?.uid ?? 'UNKNOWN';
            
            // 2. Handling Error or Missing Data (Post-Signup Race Condition)
            if (snapshot.hasError || !snapshot.hasData) {
              final error = snapshot.error;
              print('DEBUG: [DashboardScreen] Stream state for $uid: Error=$error, HasData=${snapshot.hasData}, ConnectionState=${snapshot.connectionState}');
              
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(color: AppTheme.mauveBright),
                      const SizedBox(height: 32),
                      Text(
                        l10n.analysisPending,
                        style: GoogleFonts.outfit(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        error?.toString() ?? 'Syncing with neural network...',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14),
                      ),
                      if (snapshot.hasError) ...[
                        const SizedBox(height: 32),
                        ElevatedButton(
                          onPressed: () => authService.signOut(),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.white10),
                          child: const Text('Cancel & Return to Login', style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }

            final userProfile = snapshot.data!;
            final bool isNewUser = userProfile.latestMbtResult == null && userProfile.latestIqScore == null;

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  expandedHeight: 100.0,
                  floating: false,
                  pinned: true,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  title: Text(
                    l10n.appTitle,
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 22),
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.language_rounded, color: Colors.white70),
                      onPressed: () => showDialog(
                        context: context,
                        builder: (context) => const LanguageSettingsModal(),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.check_circle_outline_rounded, color: Colors.white70),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const DailyHabitsScreen()),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.logout_rounded, color: Colors.white70),
                      onPressed: () => authService.signOut(),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      const SizedBox(height: 8),
                      Text(
                        'Welcome back',
                        style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      Text(
                        userProfile.displayName ?? userProfile.email.split('@')[0].toUpperCase(),
                        style: GoogleFonts.outfit(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 1),
                      ),
                      const SizedBox(height: 32),
                      
                      // Scores Overview
                      _buildScoreOverview(userProfile, firestoreService),
                      const SizedBox(height: 32),
                      
                      Text(
                        l10n.dailyChallenge.toUpperCase(),
                        style: const TextStyle(color: AppTheme.accentCyan, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                      ),
                      const SizedBox(height: 16),
                      
                      // Test Track Buttons
                      _buildTestTrackButtons(context, userProfile),
                      const SizedBox(height: 32),
                      
                      if (isNewUser) ...[
                        _buildNewUserPrompt(),
                        const SizedBox(height: 32),
                      ] else ...[
                        // AI Insight Card
                        FutureBuilder<Map<String, dynamic>?>(
                          future: firestoreService.getLatestSession(userProfile.uid, 'personality'),
                          builder: (context, sessionSnap) {
                            final session = sessionSnap.data;
                            return _buildAIInsightCard(session);
                          },
                        ),
                        const SizedBox(height: 24),
                        
                        // Journal Card
                        _buildJournalCard(),
                        const SizedBox(height: 32),
                      ],
                      
                      const SizedBox(height: 48), // Bottom safe area space
                    ]),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildFullScreenLoading(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: AppTheme.mauveBright),
          const SizedBox(height: 24),
          Text(
            message,
            style: GoogleFonts.outfit(color: Colors.white, fontSize: 16, letterSpacing: 1),
          ),
        ],
      ),
    );
  }

  Widget _buildAIInsightCard(Map<String, dynamic>? session) {
    final String analysis = session?['ai_analysis'] ?? 'Complete your first session to unlock deep psychological insights.';
    final String title = session != null ? 'Neural Insight' : 'Insight Locked';

    return GlassCard(
      opacity: 0.1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.accentCyan.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.psychology_rounded, color: AppTheme.accentCyan, size: 24),
              ),
              const SizedBox(width: 12),
              Text(title, style: const TextStyle(color: AppTheme.accentCyan, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            analysis,
            style: const TextStyle(color: AppTheme.textMain, fontSize: 15, height: 1.5, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }

  Widget _buildJournalCard() {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Journal Feature Preserved')));
        },
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(20),
          child: const Row(
            children: [
              Icon(Icons.auto_stories_rounded, color: AppTheme.mauveBright, size: 24),
              SizedBox(width: 16),
              Text('Reflective Journal', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
              Spacer(),
              Icon(Icons.arrow_forward_ios_rounded, color: Colors.white24, size: 14),
            ],
          ),
        ),
      ),
    );
  }
}
