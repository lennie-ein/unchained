import 'package:hive/hive.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 0)
class UserProfile extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String mascotUrl;

  @HiveField(2)
  String addictionType;

  @HiveField(3)
  DateTime startDate;

  @HiveField(4)
  int totalXP;

  @HiveField(5)
  int longestStreak;

  @HiveField(6)
  String? email;

  @HiveField(7)
  String? uid;

  UserProfile({
    required this.name,
    required this.mascotUrl,
    required this.addictionType,
    required this.startDate,
    this.totalXP = 0,
    this.longestStreak = 0,
    this.email,
    this.uid,
  });

  factory UserProfile.defaultProfile() {
    return UserProfile(
      name: 'Champion',
      mascotUrl: '',
      addictionType: 'General Addiction',
      startDate: DateTime.now(),
      totalXP: 0,
      longestStreak: 0,
    );
  }
}
