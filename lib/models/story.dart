import 'story_category.dart';

class Story {
  const Story({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.createdAt,
    required this.updatedAt,
    this.promptId,
    this.promptTitle,
  });

  final String id;
  final String title;
  final String content;
  final StoryCategory category;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? promptId;
  final String? promptTitle;

  int get wordCount => countWords(content);

  int get readingMinutes {
    final words = wordCount;
    if (words == 0) return 0;
    return (words / 200).ceil();
  }

  String get preview {
    final normalized = content.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (normalized.isEmpty) return 'Tap to continue writing your story...';
    if (normalized.length <= 130) return normalized;
    return '${normalized.substring(0, 127).trimRight()}...';
  }

  Story copyWith({
    String? id,
    String? title,
    String? content,
    StoryCategory? category,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? promptId,
    String? promptTitle,
    bool clearPrompt = false,
  }) {
    return Story(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      promptId: clearPrompt ? null : (promptId ?? this.promptId),
      promptTitle: clearPrompt ? null : (promptTitle ?? this.promptTitle),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'category': category.id,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'promptId': promptId,
      'promptTitle': promptTitle,
    };
  }

  factory Story.fromJson(Map<String, dynamic> json) {
    final now = DateTime.now();
    return Story(
      id: json['id'] as String? ?? now.microsecondsSinceEpoch.toString(),
      title: json['title'] as String? ?? 'Untitled Story',
      content: json['content'] as String? ?? '',
      category: StoryCategoryX.fromId(json['category'] as String?),
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ?? now,
      updatedAt:
          DateTime.tryParse(json['updatedAt'] as String? ?? '') ?? now,
      promptId: json['promptId'] as String?,
      promptTitle: json['promptTitle'] as String?,
    );
  }

  static int countWords(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return 0;
    return trimmed.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
  }
}
