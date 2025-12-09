import 'package:hive/hive.dart';

part 'streak_data.g.dart';

@HiveType(typeId: 1)
class StreakData extends HiveObject {
  @HiveField(0)
  int currentStreak;

  @HiveField(1)
  DateTime? lastCheckInDate;

  @HiveField(2)
  List<DateTime> checkInHistory;

  @HiveField(3)
  int totalCheckIns;

  @HiveField(4)
  bool todayCheckedIn;

  StreakData({
    this.currentStreak = 0,
    this.lastCheckInDate,
    List<DateTime>? checkInHistory,
    this.totalCheckIns = 0,
    this.todayCheckedIn = false,
  }) : checkInHistory = checkInHistory ?? [];

  bool checkIn() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (lastCheckInDate != null) {
      final lastDate = DateTime(
        lastCheckInDate!.year,
        lastCheckInDate!.month,
        lastCheckInDate!.day,
      );

      if (lastDate.isAtSameMomentAs(today)) {
        todayCheckedIn = true;
        return false;
      }

      final daysDifference = today.difference(lastDate).inDays;

      if (daysDifference == 1) {
        currentStreak++;
      } else if (daysDifference > 1) {
        currentStreak = 1;
      }
    } else {
      currentStreak = 1;
    }

    lastCheckInDate = now;
    checkInHistory.add(now);
    totalCheckIns++;
    todayCheckedIn = true;

    return true;
  }

  void resetStreak() {
    currentStreak = 0;
    lastCheckInDate = null;
    checkInHistory.clear();
    totalCheckIns = 0;
    todayCheckedIn = false;
  }

  bool get canCheckInToday {
    if (lastCheckInDate == null) return true;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final lastDate = DateTime(
      lastCheckInDate!.year,
      lastCheckInDate!.month,
      lastCheckInDate!.day,
    );

    return !lastDate.isAtSameMomentAs(today);
  }

  int get streakPercentageToday {
    if (todayCheckedIn) return 100;
    return 0;
  }
}
