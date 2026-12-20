import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plotiva/app.dart';
import 'package:plotiva/data/prompts_data.dart';
import 'package:plotiva/models/story.dart';
import 'package:plotiva/models/story_category.dart';
import 'package:plotiva/screens/main_shell.dart';
import 'package:plotiva/services/local_storage_service.dart';
import 'package:plotiva/state/plotiva_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('PromptsData', () {
    test('contains at least 40 unique prompts across all 7 categories', () {
      expect(PromptsData.all.length, greaterThanOrEqualTo(40));
      final ids = PromptsData.all.map((p) => p.id).toSet();
      expect(ids.length, PromptsData.all.length);

      for (final category in StoryCategory.values) {
        final count = PromptsData.byCategory(category).length;
        expect(count, greaterThanOrEqualTo(7),
            reason: '${category.label} should have at least 7 prompts');
      }

      for (final prompt in PromptsData.all) {
        expect(prompt.title.trim(), isNotEmpty);
        expect(prompt.promptText.trim(), isNotEmpty);
        expect(prompt.description.trim(), isNotEmpty);
        expect(prompt.examples.length, greaterThanOrEqualTo(2));
        expect(prompt.tips, isNotEmpty);
        expect(prompt.keywords, isNotEmpty);
      }
    });

    test('dailyPrompt returns a deterministic prompt for a given date', () {
      final date = DateTime(2026, 12, 20);
      final first = PromptsData.dailyPrompt(date);
      final second = PromptsData.dailyPrompt(date);
      expect(first.id, second.id);
    });
  });

  group('PlotivaController & LocalStorageService', () {
    test('persists favorites, stories CRUD, and onboarding state', () async {
      final storage = await LocalStorageService.create();
      final controller = PlotivaController(storage);

      expect(controller.isOnboardingDone, isFalse);
      await controller.completeOnboarding();
      expect(controller.isOnboardingDone, isTrue);

      // Favorite toggle
      final added = await controller.toggleFavorite('fan_01');
      expect(added, isTrue);
      expect(controller.isFavorite('fan_01'), isTrue);

      // Create story
      final created = await controller.saveStory(
        title: 'Midnight Harbor',
        content: 'The fog rolled in quietly across the brass pier.',
        category: StoryCategory.mystery,
        promptId: 'mys_02',
        promptTitle: 'Postcards From Next Thursday',
      );
      expect(created.wordCount, 9);
      expect(controller.stories.length, 1);

      // Edit story
      final updated = await controller.saveStory(
        existingId: created.id,
        title: 'Midnight Harbor Revised',
        content: 'The fog rolled in quietly across the old brass pier tonight.',
        category: StoryCategory.mystery,
        promptId: 'mys_02',
        promptTitle: 'Postcards From Next Thursday',
      );
      expect(updated.title, 'Midnight Harbor Revised');
      expect(controller.stories.length, 1);

      // Reload from a fresh controller to verify persistence
      final reloadedStorage = await LocalStorageService.create();
      final reloaded = PlotivaController(reloadedStorage);
      expect(reloaded.isOnboardingDone, isTrue);
      expect(reloaded.isFavorite('fan_01'), isTrue);
      expect(reloaded.stories.length, 1);
      expect(reloaded.stories.first.title, 'Midnight Harbor Revised');

      // Delete story
      await reloaded.deleteStory(created.id);
      expect(reloaded.stories, isEmpty);

      // Remove favorite
      final stillFav = await reloaded.toggleFavorite('fan_01');
      expect(stillFav, isFalse);
      expect(reloaded.favoriteIds, isEmpty);
    });

    test('filters prompts by category and search query', () async {
      final storage = await LocalStorageService.create();
      final controller = PlotivaController(storage);

      controller.setExploreCategory(StoryCategory.horror);
      expect(
        controller.filteredExplorePrompts
            .every((p) => p.category == StoryCategory.horror),
        isTrue,
      );

      controller.setExploreCategory(null);
      controller.setExploreSearchQuery('dragon');
      expect(controller.filteredExplorePrompts, isNotEmpty);
      expect(
        controller.filteredExplorePrompts
            .any((p) => p.title.toLowerCase().contains('dragon')),
        isTrue,
      );

      controller.clearExploreFilters();
      expect(controller.filteredExplorePrompts.length, PromptsData.all.length);
    });
  });

  group('PLOTIVA Widget Flow', () {
    testWidgets('Splash navigates to Welcome on first launch', (tester) async {
      final storage = await LocalStorageService.create();
      final controller = PlotivaController(storage);

      await tester.pumpWidget(PlotivaApp(controller: controller));
      expect(find.text('PLOTIVA'), findsOneWidget);

      // Advance past splash timer and transition
      await tester.pump(const Duration(milliseconds: 2500));
      await tester.pumpAndSettle();

      expect(find.text('Continue'), findsOneWidget);
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      expect(find.text('Explore Genres'), findsOneWidget);
      expect(controller.isOnboardingDone, isTrue);
    });

    testWidgets('Search, favorite, prompt detail, and story editor work',
        (tester) async {
      final storage = await LocalStorageService.create();
      await storage.setOnboardingDone(true);
      final controller = PlotivaController(storage);

      await tester.pumpWidget(
        PlotivaApp(controller: controller, home: const MainShell()),
      );
      await tester.pumpAndSettle();

      // Open Explore tab
      await tester.tap(find.text('Explore'));
      await tester.pumpAndSettle();
      expect(find.text('Prompt Library'), findsOneWidget);

      // Search for a prompt
      await tester.enterText(find.byType(TextField), 'Dragon');
      await tester.pumpAndSettle();
      expect(find.text('Tax Collector for the Dragons'), findsOneWidget);

      // Open Prompt Detail
      await tester.tap(find.text('Tax Collector for the Dragons'));
      await tester.pumpAndSettle();
      expect(find.text('The Writing Prompt'), findsOneWidget);
      expect(find.text('Write This Story'), findsOneWidget);

      // Save favorite from detail screen
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(controller.isFavorite('fan_04'), isTrue);

      // Open Story Editor from prompt
      await tester.tap(find.text('Write This Story'));
      await tester.pumpAndSettle();
      expect(find.text('New Story'), findsOneWidget);

      final fields = find.byType(TextField);
      await tester.enterText(fields.at(1), 'I climbed the ridge with my cup.');
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();

      expect(controller.stories.length, 1);
      expect(Story.countWords(controller.stories.first.content), 7);
    });
  });
}
