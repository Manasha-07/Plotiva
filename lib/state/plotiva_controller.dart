import 'package:material_ui/material_ui.dart';

import '../data/prompts_data.dart';
import '../models/story.dart';
import '../models/story_category.dart';
import '../models/writing_prompt.dart';
import '../services/local_storage_service.dart';

class PlotivaController extends ChangeNotifier {
  PlotivaController(this._storage) {
    _onboardingDone = _storage.isOnboardingDone;
    _useSerifEditor = _storage.useSerifEditor;
    _favoriteIds = _storage.loadFavoriteIds();
    _stories = _storage.loadStories();
  }

  final LocalStorageService _storage;

  late bool _onboardingDone;
  late bool _useSerifEditor;
  late Set<String> _favoriteIds;
  late List<Story> _stories;

  int _currentTabIndex = 0;
  StoryCategory? _selectedExploreCategory;
  String _exploreSearchQuery = '';
  int _dailyOffset = 0;

  bool get isOnboardingDone => _onboardingDone;
  bool get useSerifEditor => _useSerifEditor;
  int get currentTabIndex => _currentTabIndex;
  StoryCategory? get selectedExploreCategory => _selectedExploreCategory;
  String get exploreSearchQuery => _exploreSearchQuery;

  List<WritingPrompt> get allPrompts => PromptsData.all;

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);

  List<WritingPrompt> get favoritePrompts => PromptsData.all
      .where((p) => _favoriteIds.contains(p.id))
      .toList(growable: false);

  List<Story> get stories => List.unmodifiable(_stories);

  int get totalWordsWritten =>
      _stories.fold<int>(0, (sum, story) => sum + story.wordCount);

  WritingPrompt get dailyPrompt {
    final base = PromptsData.dailyPrompt();
    if (_dailyOffset == 0) return base;
    final baseIndex = PromptsData.all.indexWhere((p) => p.id == base.id);
    final idx = (baseIndex + _dailyOffset) % PromptsData.all.length;
    return PromptsData.all[idx < 0 ? idx + PromptsData.all.length : idx];
  }

  void shuffleDailyPrompt() {
    _dailyOffset = (_dailyOffset + 1) % PromptsData.all.length;
    notifyListeners();
  }

  void setTabIndex(int index) {
    if (_currentTabIndex == index) return;
    _currentTabIndex = index;
    notifyListeners();
  }

  void openExploreWithCategory(StoryCategory? category) {
    _selectedExploreCategory = category;
    _currentTabIndex = 1;
    notifyListeners();
  }

  void setExploreCategory(StoryCategory? category) {
    _selectedExploreCategory = category;
    notifyListeners();
  }

  void setExploreSearchQuery(String query) {
    _exploreSearchQuery = query;
    notifyListeners();
  }

  void clearExploreFilters() {
    _selectedExploreCategory = null;
    _exploreSearchQuery = '';
    notifyListeners();
  }

  List<WritingPrompt> get filteredExplorePrompts {
    return PromptsData.all.where((prompt) {
      final matchesCategory = _selectedExploreCategory == null ||
          prompt.category == _selectedExploreCategory;
      return matchesCategory && prompt.matchesQuery(_exploreSearchQuery);
    }).toList(growable: false);
  }

  bool isFavorite(String promptId) => _favoriteIds.contains(promptId);

  Future<bool> toggleFavorite(String promptId) async {
    final nowFavorite = !_favoriteIds.contains(promptId);
    if (nowFavorite) {
      _favoriteIds.add(promptId);
    } else {
      _favoriteIds.remove(promptId);
    }
    notifyListeners();
    await _storage.saveFavoriteIds(_favoriteIds);
    return nowFavorite;
  }

  Future<void> completeOnboarding() async {
    if (_onboardingDone) return;
    _onboardingDone = true;
    notifyListeners();
    await _storage.setOnboardingDone(true);
  }

  Future<void> toggleEditorFont() async {
    _useSerifEditor = !_useSerifEditor;
    notifyListeners();
    await _storage.setUseSerifEditor(_useSerifEditor);
  }

  Future<Story> saveStory({
    String? existingId,
    required String title,
    required String content,
    required StoryCategory category,
    String? promptId,
    String? promptTitle,
  }) async {
    final now = DateTime.now();
    final cleanTitle = title.trim().isEmpty ? 'Untitled Story' : title.trim();

    if (existingId != null) {
      final idx = _stories.indexWhere((s) => s.id == existingId);
      if (idx != -1) {
        final updated = _stories[idx].copyWith(
          title: cleanTitle,
          content: content,
          category: category,
          updatedAt: now,
          promptId: promptId,
          promptTitle: promptTitle,
        );
        _stories[idx] = updated;
        _stories.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
        notifyListeners();
        await _storage.saveStories(_stories);
        return updated;
      }
    }

    final created = Story(
      id: 'story_${now.microsecondsSinceEpoch}',
      title: cleanTitle,
      content: content,
      category: category,
      createdAt: now,
      updatedAt: now,
      promptId: promptId,
      promptTitle: promptTitle,
    );
    _stories = [created, ..._stories];
    notifyListeners();
    await _storage.saveStories(_stories);
    return created;
  }

  Future<void> deleteStory(String storyId) async {
    _stories = _stories.where((s) => s.id != storyId).toList();
    notifyListeners();
    await _storage.saveStories(_stories);
  }

  Story? findStoryById(String id) {
    for (final s in _stories) {
      if (s.id == id) return s;
    }
    return null;
  }
}

class PlotivaScope extends InheritedNotifier<PlotivaController> {
  const PlotivaScope({
    super.key,
    required PlotivaController controller,
    required super.child,
  }) : super(notifier: controller);

  static PlotivaController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<PlotivaScope>();
    assert(scope != null, 'PlotivaScope not found in widget tree.');
    return scope!.notifier!;
  }
}
