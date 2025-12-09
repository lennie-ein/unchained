import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:confetti/confetti.dart';
import '../providers/user_profile_provider.dart';
import '../providers/streak_provider.dart';
import '../widgets/mascot_widget.dart';
import '../widgets/custom_button.dart';
import '../theme/app_colors.dart';

class CheckInScreen extends ConsumerStatefulWidget {
  const CheckInScreen({super.key});

  @override
  ConsumerState<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends ConsumerState<CheckInScreen> {
  late ConfettiController _confettiController;
  bool _isCheckedIn = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  Future<void> _performCheckIn() async {
    setState(() {
      _isLoading = true;
    });

    final success = await ref.read(streakProvider.notifier).performCheckIn();

    if (success && mounted) {
      setState(() {
        _isCheckedIn = true;
        _isLoading = false;
      });

      final streakNotifier = ref.read(streakProvider.notifier);
      final isMilestone = streakNotifier.isStreakMilestone();

      if (isMilestone) {
        _confettiController.play();
      }

      await Future.delayed(const Duration(milliseconds: 500));

      if (mounted) {
        _showSuccessDialog(isMilestone);
      }
    } else {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('You have already checked in today!'),
            backgroundColor: AppColors.warning,
          ),
        );
      }
    }
  }

  void _showSuccessDialog(bool isMilestone) {
    final streak = ref.read(streakProvider).value;
    final currentStreak = streak?.currentStreak ?? 0;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                size: 60,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              isMilestone ? 'Milestone Reached!' : 'Well Done!',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              isMilestone
                  ? 'You\'ve reached $currentStreak days! Keep going!'
                  : 'Check-in successful! You\'re on a $currentStreak day streak!',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: 'Continue',
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProfileAsync = ref.watch(userProfileProvider);
    final streakAsync = ref.watch(streakProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Check-In'),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 40),
                userProfileAsync.when(
                  data: (profile) {
                    return Column(
                      children: [
                        MascotWidget(
                          mascotUrl: profile.mascotUrl,
                          size: 200,
                          animate: true,
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Text(
                            'Hi ${profile.name}!',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                  loading: () => const CircularProgressIndicator(),
                  error: (_, __) => const Text('Error loading profile'),
                ),
                const SizedBox(height: 40),
                streakAsync.when(
                  data: (streak) {
                    return Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardTheme.color,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Current Streak',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            '${streak.currentStreak}',
                            style: TextStyle(
                              fontSize: 72,
                              fontWeight: FontWeight.bold,
                              foreground: Paint()
                                ..shader = AppColors.primaryGradient.createShader(
                                  const Rect.fromLTWH(0, 0, 200, 70),
                                ),
                            ),
                          ),
                          Text(
                            'DAYS',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 24),
                          if (streak.canCheckInToday)
                            const Text(
                              'Ready to mark another day? 💪',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            )
                          else
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.success.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Icon(
                                    Icons.check_circle,
                                    color: AppColors.success,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Already checked in today!',
                                    style: TextStyle(
                                      color: AppColors.success,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                  loading: () => const CircularProgressIndicator(),
                  error: (_, __) => const Text('Error loading streak'),
                ),
                const SizedBox(height: 40),
                streakAsync.when(
                  data: (streak) {
                    if (streak.canCheckInToday && !_isCheckedIn) {
                      return CustomButton(
                        text: 'Check In Now',
                        onPressed: _performCheckIn,
                        icon: Icons.check_circle_outline,
                        isLoading: _isLoading,
                      );
                    }
                    return CustomButton(
                      text: 'Back to Dashboard',
                      onPressed: () => Navigator.of(context).pop(),
                      backgroundColor: AppColors.unchainBlue,
                      icon: Icons.home,
                    );
                  },
                  loading: () => const SizedBox(),
                  error: (_, __) => const SizedBox(),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2,
              maxBlastForce: 5,
              minBlastForce: 2,
              emissionFrequency: 0.05,
              numberOfParticles: 50,
              gravity: 0.3,
              colors: const [
                AppColors.unchainGreen,
                AppColors.unchainYellow,
                AppColors.unchainBlue,
                AppColors.unchainCoral,
                AppColors.unchainPurple,
                AppColors.unchainPink,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
