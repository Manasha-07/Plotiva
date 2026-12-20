import 'package:material_ui/material_ui.dart';

enum StoryCategory {
  fantasy,
  mystery,
  romance,
  adventure,
  horror,
  scienceFiction,
  comedy,
}

extension StoryCategoryX on StoryCategory {
  String get id => name;

  String get label {
    switch (this) {
      case StoryCategory.fantasy:
        return 'Fantasy';
      case StoryCategory.mystery:
        return 'Mystery';
      case StoryCategory.romance:
        return 'Romance';
      case StoryCategory.adventure:
        return 'Adventure';
      case StoryCategory.horror:
        return 'Horror';
      case StoryCategory.scienceFiction:
        return 'Science Fiction';
      case StoryCategory.comedy:
        return 'Comedy';
    }
  }

  String get shortLabel {
    switch (this) {
      case StoryCategory.scienceFiction:
        return 'Sci-Fi';
      default:
        return label;
    }
  }

  String get tagline {
    switch (this) {
      case StoryCategory.fantasy:
        return 'Magic, myths & hidden realms';
      case StoryCategory.mystery:
        return 'Secrets, clues & sharp twists';
      case StoryCategory.romance:
        return 'Spark, longing & soft hearts';
      case StoryCategory.adventure:
        return 'Maps, courage & wild roads';
      case StoryCategory.horror:
        return 'Shadows, dread & midnight chills';
      case StoryCategory.scienceFiction:
        return 'Stars, futures & bold ideas';
      case StoryCategory.comedy:
        return 'Wit, chaos & bright laughs';
    }
  }

  IconData get icon {
    switch (this) {
      case StoryCategory.fantasy:
        return Icons.auto_awesome_rounded;
      case StoryCategory.mystery:
        return Icons.manage_search_rounded;
      case StoryCategory.romance:
        return Icons.favorite_rounded;
      case StoryCategory.adventure:
        return Icons.explore_rounded;
      case StoryCategory.horror:
        return Icons.dark_mode_rounded;
      case StoryCategory.scienceFiction:
        return Icons.rocket_launch_rounded;
      case StoryCategory.comedy:
        return Icons.sentiment_very_satisfied_rounded;
    }
  }

  /// Harmonious purple/lavender-leaning accent for each genre.
  Color get accentColor {
    switch (this) {
      case StoryCategory.fantasy:
        return const Color(0xFF7C3AED);
      case StoryCategory.mystery:
        return const Color(0xFF4338CA);
      case StoryCategory.romance:
        return const Color(0xFFC026D3);
      case StoryCategory.adventure:
        return const Color(0xFF5B21B6);
      case StoryCategory.horror:
        return const Color(0xFF3B0764);
      case StoryCategory.scienceFiction:
        return const Color(0xFF6D28D9);
      case StoryCategory.comedy:
        return const Color(0xFF8B5CF6);
    }
  }

  Color get softBackground {
    switch (this) {
      case StoryCategory.fantasy:
        return const Color(0xFFF3EEFF);
      case StoryCategory.mystery:
        return const Color(0xFFEEF0FF);
      case StoryCategory.romance:
        return const Color(0xFFFDF0FF);
      case StoryCategory.adventure:
        return const Color(0xFFEDE9FE);
      case StoryCategory.horror:
        return const Color(0xFFF0E8F8);
      case StoryCategory.scienceFiction:
        return const Color(0xFFECE9FF);
      case StoryCategory.comedy:
        return const Color(0xFFF5F0FF);
    }
  }

  List<Color> get gradient {
    switch (this) {
      case StoryCategory.fantasy:
        return const [Color(0xFF4C1D95), Color(0xFF8B5CF6)];
      case StoryCategory.mystery:
        return const [Color(0xFF1E1B4B), Color(0xFF4F46E5)];
      case StoryCategory.romance:
        return const [Color(0xFF701A75), Color(0xFFD946EF)];
      case StoryCategory.adventure:
        return const [Color(0xFF2E1065), Color(0xFF7C3AED)];
      case StoryCategory.horror:
        return const [Color(0xFF19052B), Color(0xFF581C87)];
      case StoryCategory.scienceFiction:
        return const [Color(0xFF312E81), Color(0xFF7C3AED)];
      case StoryCategory.comedy:
        return const [Color(0xFF5B21B6), Color(0xFFA78BFA)];
    }
  }

  static StoryCategory fromId(String? value) {
    return StoryCategory.values.firstWhere(
      (c) => c.name == value,
      orElse: () => StoryCategory.fantasy,
    );
  }
}
