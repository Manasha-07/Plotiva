import 'story_category.dart';

enum PromptDifficulty { easy, medium, challenging }

extension PromptDifficultyX on PromptDifficulty {
  String get label {
    switch (this) {
      case PromptDifficulty.easy:
        return 'Warm-Up';
      case PromptDifficulty.medium:
        return 'Crafted';
      case PromptDifficulty.challenging:
        return 'Deep Dive';
    }
  }
}

class WritingPrompt {
  const WritingPrompt({
    required this.id,
    required this.title,
    required this.promptText,
    required this.category,
    required this.description,
    required this.examples,
    required this.tips,
    required this.keywords,
    required this.difficulty,
    required this.estimatedWords,
    required this.estimatedMinutes,
  });

  final String id;
  final String title;
  final String promptText;
  final StoryCategory category;
  final String description;
  final List<String> examples;
  final List<String> tips;
  final List<String> keywords;
  final PromptDifficulty difficulty;
  final int estimatedWords;
  final int estimatedMinutes;

  bool matchesQuery(String query) {
    final trimmed = query.trim().toLowerCase();
    if (trimmed.isEmpty) return true;
    return title.toLowerCase().contains(trimmed) ||
        promptText.toLowerCase().contains(trimmed) ||
        description.toLowerCase().contains(trimmed) ||
        category.label.toLowerCase().contains(trimmed) ||
        keywords.any((k) => k.toLowerCase().contains(trimmed));
  }
}
