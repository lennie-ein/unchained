import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/storage_service.dart';
import 'storage_provider.dart';

final themeProvider = StateNotifierProvider<ThemeNotifier, bool>((ref) {
  final storageService = ref.watch(storageServiceProvider);
  return ThemeNotifier(storageService);
});

class ThemeNotifier extends StateNotifier<bool> {
  final StorageService _storageService;

  ThemeNotifier(this._storageService) : super(false) {
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final isDark = await _storageService.isDarkMode();
    state = isDark;
  }

  Future<void> toggleTheme() async {
    state = !state;
    await _storageService.setDarkMode(state);
  }

  Future<void> setTheme(bool isDark) async {
    state = isDark;
    await _storageService.setDarkMode(isDark);
  }
}
