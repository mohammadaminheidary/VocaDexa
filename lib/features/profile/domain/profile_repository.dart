class LocalProfile {
  const LocalProfile({
    required this.id,
    required this.locale,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.timezone,
    required this.dailyGoal,
  });

  final String id;
  final String locale;
  final String sourceLanguage;
  final String targetLanguage;
  final String timezone;
  final int dailyGoal;
}

abstract interface class ProfileRepository {
  Future<LocalProfile> create({
    required String locale,
    required String sourceLanguage,
    required String targetLanguage,
    required String timezone,
    int dailyGoal = 10,
  });

  Stream<List<LocalProfile>> watchAll();

  Future<LocalProfile?> findFirst();
}
