import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/story.dart';

class LocalStorageService {
  LocalStorageService(this._prefs);

  static const String _keyOnboardingDone = 'plotiva_onboarding_done';
  static const String _keyFavoriteIds = 'plotiva_favorite_prompt_ids';
  static const String _keyStories = 'plotiva_stories_json';
  static const String _keyUseSerifEditor = 'plotiva_editor_serif';

  final SharedPreferences _prefs;

  static Future<LocalStorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalStorageService(prefs);
  }

  bool get isOnboardingDone => _prefs.getBool(_keyOnboardingDone) ?? false;

  Future<void> setOnboardingDone(bool value) async {
    await _prefs.setBool(_keyOnboardingDone, value);
  }

  bool get useSerifEditor => _prefs.getBool(_keyUseSerifEditor) ?? false;

  Future<void> setUseSerifEditor(bool value) async {
    await _prefs.setBool(_keyUseSerifEditor, value);
  }

  Set<String> loadFavoriteIds() {
    final list = _prefs.getStringList(_keyFavoriteIds) ?? const <String>[];
    return list.toSet();
  }

  Future<void> saveFavoriteIds(Set<String> ids) async {
    await _prefs.setStringList(_keyFavoriteIds, ids.toList()..sort());
  }

  List<Story> loadStories() {
    final raw = _prefs.getString(_keyStories);
    if (raw == null || raw.isEmpty) return <Story>[];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return <Story>[];
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(Story.fromJson)
          .toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    } catch (_) {
      return <Story>[];
    }
  }

  Future<void> saveStories(List<Story> stories) async {
    final encoded = jsonEncode(stories.map((s) => s.toJson()).toList());
    await _prefs.setString(_keyStories, encoded);
  }
}
