import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/streak_data.dart';
import '../services/storage_service.dart';
import 'storage_provider.dart';
import 'user_profile_provider.dart';

final streakProvider = StateNotifierProvider<StreakNotifier, AsyncValue<StreakData>>((ref) {
  final storageService = ref.watch(storageServiceProvider);
  return StreakNotifier(storageService, ref);
});

class StreakNotifier extends StateNotifier<AsyncValue<StreakData>> {
  final StorageService _storageService;
  final Ref _ref;

  StreakNotifier(this._storageService, this._ref) : super(const AsyncValue.loading()) {
    _loadStreak();
  }

  Future<void> _loadStreak() async {
    try {
      final streak = await _storageService.getStreakData();
      _checkAndUpdateDailyStatus(streak);
      state = AsyncValue.data(streak);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  void _checkAndUpdateDailyStatus(StreakData streak) {
    if (streak.lastCheckInDate != null) {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final lastDate = DateTime(
        streak.lastCheckInDate!.year,
        streak.lastCheckInDate!.month,
        streak.lastCheckInDate!.day,
      );

      if (!lastDate.isAtSameMomentAs(today)) {
        streak.todayCheckedIn = false;
      }
    }
  }

  Future<bool> performCheckIn() async {
    final currentStreak = state.value;
    if (currentStreak != null) {
      final wasSuccessful = currentStreak.checkIn();

      if (wasSuccessful) {
        await _storageService.saveStreakData(currentStreak);
        state = AsyncValue.data(currentStreak);

        final xpGained = 10 + (currentStreak.currentStreak * 2);
        await _ref.read(userProfileProvider.notifier).updateXP(xpGained);
        await _ref.read(userProfileProvider.notifier).updateLongestStreak(currentStreak.currentStreak);

        return true;
      }
    }
    return false;
  }

  Future<void> resetStreak() async {
    final currentStreak = state.value;
    if (currentStreak != null) {
      currentStreak.resetStreak();
      await _storageService.saveStreakData(currentStreak);
      state = AsyncValue.data(currentStreak);
    }
  }

  int getMilestoneProgress() {
    final currentStreak = state.value;
    if (currentStreak != null) {
      final milestones = [7, 14, 30, 60, 90, 180, 365];
      for (var milestone in milestones) {
        if (currentStreak.currentStreak < milestone) {
          return ((currentStreak.currentStreak / milestone) * 100).toInt();
        }
      }
      return 100;
    }
    return 0;
  }

  int getNextMilestone() {
    final currentStreak = state.value;
    if (currentStreak != null) {
      final milestones = [7, 14, 30, 60, 90, 180, 365];
      for (var milestone in milestones) {
        if (currentStreak.currentStreak < milestone) {
          return milestone;
        }
      }
      return 365;
    }
    return 7;
  }

  bool isStreakMilestone() {
    final currentStreak = state.value;
    if (currentStreak != null) {
      final milestones = [7, 14, 30, 60, 90, 180, 365];
      return milestones.contains(currentStreak.currentStreak);
    }
    return false;
  }
}
