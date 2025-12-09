import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_profile.dart';
import '../models/streak_data.dart';

class StorageService {
  static const String userProfileBox = 'userProfileBox';
  static const String streakDataBox = 'streakDataBox';
  static const String settingsBox = 'settingsBox';

  static Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(UserProfileAdapter());
    Hive.registerAdapter(StreakDataAdapter());

    await Hive.openBox<UserProfile>(userProfileBox);
    await Hive.openBox<StreakData>(streakDataBox);
    await Hive.openBox(settingsBox);
  }

  Box<UserProfile> get userProfileBoxInstance => Hive.box<UserProfile>(userProfileBox);
  Box<StreakData> get streakDataBoxInstance => Hive.box<StreakData>(streakDataBox);
  Box get settingsBoxInstance => Hive.box(settingsBox);

  Future<UserProfile> getUserProfile() async {
    final box = userProfileBoxInstance;
    if (box.isEmpty) {
      final defaultProfile = UserProfile.defaultProfile();
      await box.put('profile', defaultProfile);
      return defaultProfile;
    }
    return box.get('profile')!;
  }

  Future<void> saveUserProfile(UserProfile profile) async {
    final box = userProfileBoxInstance;
    await box.put('profile', profile);
  }

  Future<StreakData> getStreakData() async {
    final box = streakDataBoxInstance;
    if (box.isEmpty) {
      final defaultStreak = StreakData();
      await box.put('streak', defaultStreak);
      return defaultStreak;
    }
    return box.get('streak')!;
  }

  Future<void> saveStreakData(StreakData streakData) async {
    final box = streakDataBoxInstance;
    await box.put('streak', streakData);
  }

  Future<bool> isDarkMode() async {
    final box = settingsBoxInstance;
    return box.get('darkMode', defaultValue: false);
  }

  Future<void> setDarkMode(bool value) async {
    final box = settingsBoxInstance;
    await box.put('darkMode', value);
  }

  Future<void> resetAllData() async {
    await userProfileBoxInstance.clear();
    await streakDataBoxInstance.clear();
  }
}
