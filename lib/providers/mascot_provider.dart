import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/mascot_service.dart';

final mascotServiceProvider = Provider<MascotService>((ref) {
  return MascotService();
});

final newMascotProvider = Provider<String>((ref) {
  final mascotService = ref.watch(mascotServiceProvider);
  return mascotService.generateRandomMascot();
});

final mascotOptionsProvider = Provider<List<String>>((ref) {
  final mascotService = ref.watch(mascotServiceProvider);
  return mascotService.generateMultipleMascots(6);
});
