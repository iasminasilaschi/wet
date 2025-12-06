import 'package:flutter/material.dart';
import '../models/hydration_state.dart';
import '../services/preferences_service.dart';

class HydrationController extends ChangeNotifier {
  final PreferencesService _prefsService;
  HydrationState _state = HydrationState.initial();

  HydrationController(this._prefsService);

  // Getters
  int get dailyGoalMl => _state.dailyGoalMl;
  int get cupSizeMl => _state.cupSizeMl;
  int get todayIntakeMl => _state.todayIntakeMl;
  String get lastIntakeDate => _state.lastIntakeDate;
  bool get hasCompletedOnboarding => _state.hasCompletedOnboarding;

  double get progress {
    if (dailyGoalMl == 0) return 0.0;
    return (todayIntakeMl / dailyGoalMl).clamp(0.0, 1.0);
  }

  // Initialize from preferences
  Future<void> init() async {
    _state = await _prefsService.loadState();
    _checkAndResetIfNewDay();
    notifyListeners();
  }

  // Complete onboarding with selected daily goal
  Future<void> completeOnboarding(int selectedGoalMl) async {
    _state = _state.copyWith(
      dailyGoalMl: selectedGoalMl,
      hasCompletedOnboarding: true,
    );
    await _prefsService.saveState(_state);
    notifyListeners();
  }

  // Add a drink
  Future<void> addDrink() async {
    _checkAndResetIfNewDay();

    _state = _state.copyWith(
      todayIntakeMl: todayIntakeMl + cupSizeMl,
      lastIntakeDate: _getTodayString(),
    );
    await _prefsService.saveState(_state);
    notifyListeners();
  }

  // Set daily goal
  Future<void> setDailyGoal(int goalMl) async {
    _state = _state.copyWith(dailyGoalMl: goalMl);
    await _prefsService.saveDailyGoal(goalMl);
    notifyListeners();
  }

  // Set cup size
  Future<void> setCupSize(int sizeMl) async {
    _state = _state.copyWith(cupSizeMl: sizeMl);
    await _prefsService.saveCupSize(sizeMl);
    notifyListeners();
  }

  // Check if it's a new day and reset intake if needed
  void _checkAndResetIfNewDay() {
    final today = _getTodayString();
    if (lastIntakeDate.isNotEmpty && lastIntakeDate != today) {
      _state = _state.copyWith(todayIntakeMl: 0, lastIntakeDate: today);
      _prefsService.saveState(_state);
    }
  }

  // Get today's date as a string (YYYY-MM-DD)
  String _getTodayString() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }
}
