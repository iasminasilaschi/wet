import 'package:shared_preferences/shared_preferences.dart';
import '../models/hydration_state.dart';

class PreferencesService {
  static const String _keyDailyGoalMl = 'dailyGoalMl';
  static const String _keyCupSizeMl = 'cupSizeMl';
  static const String _keyTodayIntakeMl = 'todayIntakeMl';
  static const String _keyLastIntakeDate = 'lastIntakeDate';
  static const String _keyHasCompletedOnboarding = 'hasCompletedOnboarding';

  Future<HydrationState> loadState() async {
    final prefs = await SharedPreferences.getInstance();

    return HydrationState(
      dailyGoalMl: prefs.getInt(_keyDailyGoalMl) ?? 2000,
      cupSizeMl: prefs.getInt(_keyCupSizeMl) ?? 250,
      todayIntakeMl: prefs.getInt(_keyTodayIntakeMl) ?? 0,
      lastIntakeDate: prefs.getString(_keyLastIntakeDate) ?? '',
      hasCompletedOnboarding:
          prefs.getBool(_keyHasCompletedOnboarding) ?? false,
    );
  }

  Future<void> saveState(HydrationState state) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt(_keyDailyGoalMl, state.dailyGoalMl);
    await prefs.setInt(_keyCupSizeMl, state.cupSizeMl);
    await prefs.setInt(_keyTodayIntakeMl, state.todayIntakeMl);
    await prefs.setString(_keyLastIntakeDate, state.lastIntakeDate);
    await prefs.setBool(
      _keyHasCompletedOnboarding,
      state.hasCompletedOnboarding,
    );
  }

  Future<void> saveDailyGoal(int goalMl) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyDailyGoalMl, goalMl);
  }

  Future<void> saveCupSize(int cupMl) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyCupSizeMl, cupMl);
  }

  Future<void> saveTodayIntake(int intakeMl) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyTodayIntakeMl, intakeMl);
  }

  Future<void> saveLastIntakeDate(String date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLastIntakeDate, date);
  }

  Future<void> saveOnboardingComplete(bool completed) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyHasCompletedOnboarding, completed);
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
