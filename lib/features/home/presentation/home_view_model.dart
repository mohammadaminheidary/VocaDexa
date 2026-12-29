import 'package:flutter_riverpod/flutter_riverpod.dart';

final homeViewModelProvider = Provider<HomeViewModel>(
  (ref) => const HomeViewModel(
    name: 'Alex',
    reviewCount: 24,
    wordsToday: 12,
    dailyGoal: 20,
    totalWords: 248,
    masteredWords: 86,
    streakDays: 7,
    recommendations: [
      WordSuggestion('luminous', '/ˈluː.mɪ.nəs/'),
      WordSuggestion('breeze', '/briːz/'),
    ],
  ),
);

class HomeViewModel {
  const HomeViewModel({
    required this.name,
    required this.reviewCount,
    required this.wordsToday,
    required this.dailyGoal,
    required this.totalWords,
    required this.masteredWords,
    required this.streakDays,
    required this.recommendations,
  });

  final String name;
  final int reviewCount;
  final int wordsToday;
  final int dailyGoal;
  final int totalWords;
  final int masteredWords;
  final int streakDays;
  final List<WordSuggestion> recommendations;

  double get progress =>
      dailyGoal > 0 ? (wordsToday / dailyGoal).clamp(0, 1) : 0;
}

class WordSuggestion {
  const WordSuggestion(this.word, this.pronunciation);

  final String word;
  final String pronunciation;
}
