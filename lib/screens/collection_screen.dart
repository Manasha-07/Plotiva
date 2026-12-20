import 'package:material_ui/material_ui.dart';

import '../models/story.dart';
import '../models/writing_prompt.dart';
import '../state/plotiva_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/prompt_card.dart';
import '../widgets/story_card.dart';
import 'prompt_detail_screen.dart';
import 'story_editor_screen.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  int _selectedSegment = 0; // 0 = My Stories, 1 = Saved Prompts

  Future<void> _confirmDeleteStory(BuildContext context, Story story) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete story?'),
          content: Text(
            '“${story.title}” will be permanently removed from this device.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.danger,
                minimumSize: const Size(0, 42),
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      await PlotivaScope.of(context).deleteStory(story.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Story deleted')),
        );
    }
  }

  Future<void> _toggleFav(BuildContext context, WritingPrompt prompt) async {
    final added = await PlotivaScope.of(context).toggleFavorite(prompt.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            added ? 'Saved to My Collection' : 'Removed from saved prompts',
          ),
          duration: const Duration(milliseconds: 1600),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final controller = PlotivaScope.of(context);
    final stories = controller.stories;
    final favorites = controller.favoritePrompts;

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'My Collection',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'Stored privately and offline on your device',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColors.inkSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                // Summary Strip
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: AppColors.heroGradient,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _CollectionMetric(
                          value: '${stories.length}',
                          label: 'My Stories',
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 34,
                        color: AppColors.white.withValues(alpha: 0.24),
                      ),
                      Expanded(
                        child: _CollectionMetric(
                          value: '${favorites.length}',
                          label: 'Saved Prompts',
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 34,
                        color: AppColors.white.withValues(alpha: 0.24),
                      ),
                      Expanded(
                        child: _CollectionMetric(
                          value: '${controller.totalWordsWritten}',
                          label: 'Total Words',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Segmented Toggle
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: AppColors.lavenderSoft,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.lavenderBorder),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _SegmentButton(
                          label: 'My Stories (${stories.length})',
                          icon: Icons.history_edu_rounded,
                          selected: _selectedSegment == 0,
                          onTap: () => setState(() => _selectedSegment = 0),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _SegmentButton(
                          label: 'Favorites (${favorites.length})',
                          icon: Icons.favorite_rounded,
                          selected: _selectedSegment == 1,
                          onTap: () => setState(() => _selectedSegment = 1),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 240),
              child: _selectedSegment == 0
                  ? _buildStoriesList(context, stories)
                  : _buildFavoritesList(context, controller, favorites),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoriesList(BuildContext context, List<Story> stories) {
    if (stories.isEmpty) {
      return EmptyStateView(
        key: const ValueKey<String>('empty_stories'),
        icon: Icons.history_edu_rounded,
        title: 'Your bookshelf is waiting',
        message:
            'Draft a scene from any prompt or start with a blank page. Every story saves safely offline.',
        actionLabel: 'Write First Story',
        onAction: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const StoryEditorScreen(),
            ),
          );
        },
      );
    }

    return ListView.separated(
      key: const ValueKey<String>('stories_list'),
      padding: const EdgeInsets.fromLTRB(20, 2, 20, 108),
      itemCount: stories.length,
      separatorBuilder: (context, index) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final story = stories[index];
        return StoryCard(
          story: story,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => StoryEditorScreen(existingStory: story),
              ),
            );
          },
          onDelete: () => _confirmDeleteStory(context, story),
        );
      },
    );
  }

  Widget _buildFavoritesList(
    BuildContext context,
    PlotivaController controller,
    List<WritingPrompt> favorites,
  ) {
    if (favorites.isEmpty) {
      return EmptyStateView(
        key: const ValueKey<String>('empty_favs'),
        icon: Icons.favorite_border_rounded,
        title: 'No saved prompts yet',
        message:
            'Tap the heart icon on any writing prompt to keep it handy for your next creative session.',
        actionLabel: 'Explore Prompts',
        onAction: () => controller.setTabIndex(1),
      );
    }

    return ListView.separated(
      key: const ValueKey<String>('favs_list'),
      padding: const EdgeInsets.fromLTRB(20, 2, 20, 108),
      itemCount: favorites.length,
      separatorBuilder: (context, index) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final prompt = favorites[index];
        return PromptCard(
          prompt: prompt,
          isFavorite: true,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => PromptDetailScreen(prompt: prompt),
              ),
            );
          },
          onToggleFavorite: () => _toggleFav(context, prompt),
        );
      },
    );
  }
}

class _CollectionMetric extends StatelessWidget {
  const _CollectionMetric({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: AppColors.white,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: AppColors.lavenderSoft.withValues(alpha: 0.9),
          ),
        ),
      ],
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: selected ? AppColors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: AppColors.deepPlum.withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 16,
                  color: selected ? AppColors.primary : AppColors.inkMuted,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color:
                          selected ? AppColors.deepPlum : AppColors.inkSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
