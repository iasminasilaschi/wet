class HydrationState {
  final int dailyGoalMl;
  final int cupSizeMl;
  final int todayIntakeMl;
  final String lastIntakeDate;
  final bool hasCompletedOnboarding;

  HydrationState({
    required this.dailyGoalMl,
    required this.cupSizeMl,
    required this.todayIntakeMl,
    required this.lastIntakeDate,
    required this.hasCompletedOnboarding,
  });

  factory HydrationState.initial() {
    return HydrationState(
      dailyGoalMl: 2000,
      cupSizeMl: 250,
      todayIntakeMl: 0,
      lastIntakeDate: '',
      hasCompletedOnboarding: false,
    );
  }

  HydrationState copyWith({
    int? dailyGoalMl,
    int? cupSizeMl,
    int? todayIntakeMl,
    String? lastIntakeDate,
    bool? hasCompletedOnboarding,
  }) {
    return HydrationState(
      dailyGoalMl: dailyGoalMl ?? this.dailyGoalMl,
      cupSizeMl: cupSizeMl ?? this.cupSizeMl,
      todayIntakeMl: todayIntakeMl ?? this.todayIntakeMl,
      lastIntakeDate: lastIntakeDate ?? this.lastIntakeDate,
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dailyGoalMl': dailyGoalMl,
      'cupSizeMl': cupSizeMl,
      'todayIntakeMl': todayIntakeMl,
      'lastIntakeDate': lastIntakeDate,
      'hasCompletedOnboarding': hasCompletedOnboarding,
    };
  }

  factory HydrationState.fromJson(Map<String, dynamic> json) {
    return HydrationState(
      dailyGoalMl: json['dailyGoalMl'] as int? ?? 2000,
      cupSizeMl: json['cupSizeMl'] as int? ?? 250,
      todayIntakeMl: json['todayIntakeMl'] as int? ?? 0,
      lastIntakeDate: json['lastIntakeDate'] as String? ?? '',
      hasCompletedOnboarding: json['hasCompletedOnboarding'] as bool? ?? false,
    );
  }
}
