import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_profile.dart';
import '../services/storage_service.dart';
import 'storage_provider.dart';

final userProfileProvider = StateNotifierProvider<UserProfileNotifier, AsyncValue<UserProfile>>((ref) {
  final storageService = ref.watch(storageServiceProvider);
  return UserProfileNotifier(storageService);
});

class UserProfileNotifier extends StateNotifier<AsyncValue<UserProfile>> {
  final StorageService _storageService;

  UserProfileNotifier(this._storageService) : super(const AsyncValue.loading()) {
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final profile = await _storageService.getUserProfile();
      state = AsyncValue.data(profile);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> updateProfile(UserProfile profile) async {
    try {
      await _storageService.saveUserProfile(profile);
      state = AsyncValue.data(profile);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> updateMascot(String mascotUrl) async {
    final currentProfile = state.value;
    if (currentProfile != null) {
      currentProfile.mascotUrl = mascotUrl;
      await updateProfile(currentProfile);
    }
  }

  Future<void> updateXP(int xp) async {
    final currentProfile = state.value;
    if (currentProfile != null) {
      currentProfile.totalXP += xp;
      await updateProfile(currentProfile);
    }
  }

  Future<void> updateLongestStreak(int streak) async {
    final currentProfile = state.value;
    if (currentProfile != null) {
      if (streak > currentProfile.longestStreak) {
        currentProfile.longestStreak = streak;
        await updateProfile(currentProfile);
      }
    }
  }

  Future<void> updateAuthInfo(String? email, String? uid) async {
    final currentProfile = state.value;
    if (currentProfile != null) {
      currentProfile.email = email;
      currentProfile.uid = uid;
      await updateProfile(currentProfile);
    }
  }
}
