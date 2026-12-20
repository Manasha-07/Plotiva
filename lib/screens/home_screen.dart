import 'package:material_ui/material_ui.dart';

import '../data/prompts_data.dart';
import '../models/story.dart';
import '../models/story_category.dart';
import '../models/writing_prompt.dart';
import '../state/plotiva_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/category_chip.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/plotiva_logo.dart';
import '../widgets/prompt_card.dart';
import 'prompt_detail_screen.dart';
import 'story_editor_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning, writer';
    if (hour < 17) return 'Good afternoon, writer';
    return 'Good evening, writer';
  }

  String _todayLabel() {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final now = DateTime.now();
    return '${days[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}';
  }

  void _openPrompt(BuildContext context, WritingPrompt prompt) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PromptDetailScreen(prompt: prompt),
      ),
    );
  }

  void _openStory(BuildContext context, {Story? story, WritingPrompt? prompt}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => StoryEditorScreen(
          existingStory: story,
          linkedPrompt: prompt,
        ),
      ),
    );
  }

  Future<void> _toggleFav(BuildContext context, WritingPrompt prompt) async {
    final controller = PlotivaScope.of(context);
    final added = await controller.toggleFavorite(prompt.id);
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
    final daily = controller.dailyPrompt;
    final featured = controller.allPrompts
        .where((p) => p.id != daily.id)
        .take(4)
        .toList(growable: false);
    final latestStory =
        controller.stories.isNotEmpty ? controller.stories.first : null;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            sliver: SliverToBoxAdapter(
              child: FadeSlideIn(
                child: Row(
                  children: [
                    const PlotivaLogo(size: 44, light: false),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _greeting(),
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 1),
                          const Text(
                            'PLOTIVA',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                              color: AppColors.deepPlum,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.lavenderSoft,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.lavenderBorder),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.offline_pin_rounded,
                            size: 14,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _todayLabel(),
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.deepPurple,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Daily Prompt Hero Card
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            sliver: SliverToBoxAdapter(
              child: FadeSlideIn(
                delayMs: 70,
                child: _DailyPromptHeroCard(
                  prompt: daily,
                  isFavorite: controller.isFavorite(daily.id),
                  onOpen: () => _openPrompt(context, daily),
                  onWriteNow: () => _openStory(context, prompt: daily),
                  onShuffle: controller.shuffleDailyPrompt,
                  onToggleFavorite: () => _toggleFav(context, daily),
                ),
              ),
            ),
          ),

          // Quick Stats Row
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            sliver: SliverToBoxAdapter(
              child: FadeSlideIn(
                delayMs: 120,
                child: Row(
                  children: [
                    Expanded(
                      child: _StatPill(
                        icon: Icons.favorite_rounded,
                        value: '${controller.favoriteIds.length}',
                        label: 'Saved',
                        onTap: () => controller.setTabIndex(2),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatPill(
                        icon: Icons.menu_book_rounded,
                        value: '${controller.stories.length}',
                        label: 'Stories',
                        onTap: () => controller.setTabIndex(2),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatPill(
                        icon: Icons.auto_stories_rounded,
                        value: '${controller.totalWordsWritten}',
                        label: 'Words',
                        onTap: () => _openStory(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Continue Writing Card (when user has a story)
          if (latestStory != null)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              sliver: SliverToBoxAdapter(
                child: FadeSlideIn(
                  delayMs: 150,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.lavenderSoft,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: AppColors.lavenderBorder),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _openStory(context, story: latestStory),
                        borderRadius: BorderRadius.circular(22),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                width: 46,
                                height: 46,
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Icon(
                                  Icons.history_edu_rounded,
                                  color: AppColors.primary,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'CONTINUE WRITING',
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.9,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      latestStory.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.ink,
                                      ),
                                    ),
                                    Text(
                                      '${latestStory.wordCount} words · ${latestStory.category.label}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.inkSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 15,
                                color: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // Genres Section Header
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 12, 12),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  const Text(
                    'Explore Genres',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                      color: AppColors.ink,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => controller.openExploreWithCategory(null),
                    child: const Text(
                      'See all 49',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Horizontal Genre Carousel
          SliverToBoxAdapter(
            child: SizedBox(
              height: 126,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: StoryCategory.values.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final category = StoryCategory.values[index];
                  final count = PromptsData.byCategory(category).length;
                  return CategoryTile(
                    category: category,
                    count: count,
                    onTap: () => controller.openExploreWithCategory(category),
                  );
                },
              ),
            ),
          ),

          // More Sparks Section Header
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 12, 12),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  const Text(
                    'Fresh Story Sparks',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                      color: AppColors.ink,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => controller.setTabIndex(1),
                    child: const Text(
                      'Browse',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 106),
            sliver: SliverList.separated(
              itemCount: featured.length,
              separatorBuilder: (context, index) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final prompt = featured[index];
                return FadeSlideIn(
                  delayMs: 60 * index,
                  child: PromptCard(
                    prompt: prompt,
                    isFavorite: controller.isFavorite(prompt.id),
                    onTap: () => _openPrompt(context, prompt),
                    onToggleFavorite: () => _toggleFav(context, prompt),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyPromptHeroCard extends StatelessWidget {
  const _DailyPromptHeroCard({
    required this.prompt,
    required this.isFavorite,
    required this.onOpen,
    required this.onWriteNow,
    required this.onShuffle,
    required this.onToggleFavorite,
  });

  final WritingPrompt prompt;
  final bool isFavorite;
  final VoidCallback onOpen;
  final VoidCallback onWriteNow;
  final VoidCallback onShuffle;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.28),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            top: -36,
            right: -30,
            child: Container(
              width: 148,
              height: 148,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.white.withValues(alpha: 0.1),
              ),
            ),
          ),
          Positioned(
            bottom: -48,
            left: -24,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.softLilac.withValues(alpha: 0.14),
              ),
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onOpen,
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: AppColors.white.withValues(alpha: 0.24),
                            ),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.wb_twilight_rounded,
                                size: 13.5,
                                color: AppColors.lavenderSoft,
                              ),
                              SizedBox(width: 5),
                              Text(
                                'DAILY PROMPT',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.0,
                                  color: AppColors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        Material(
                          color: AppColors.white.withValues(alpha: 0.16),
                          shape: const CircleBorder(),
                          child: InkWell(
                            onTap: onShuffle,
                            customBorder: const CircleBorder(),
                            child: const Tooltip(
                              message: 'Show another prompt',
                              child: Padding(
                                padding: EdgeInsets.all(9),
                                child: Icon(
                                  Icons.refresh_rounded,
                                  size: 18,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FavoriteIconButton(
                          isFavorite: isFavorite,
                          onPressed: onToggleFavorite,
                          onDark: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 280),
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.08),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: Column(
                        key: ValueKey<String>(prompt.id),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            prompt.category.label.toUpperCase(),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.1,
                              color: AppColors.softLilac.withValues(alpha: 0.95),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            prompt.title,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.4,
                              height: 1.2,
                              color: AppColors.white,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            prompt.promptText,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14.5,
                              height: 1.5,
                              color: AppColors.lavenderSoft
                                  .withValues(alpha: 0.95),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: onWriteNow,
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.white,
                              foregroundColor: AppColors.deepPlum,
                              minimumSize: const Size(0, 46),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            icon: const Icon(Icons.edit_rounded, size: 17),
                            label: const Text(
                              'Write Story',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        OutlinedButton(
                          onPressed: onOpen,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.white,
                            minimumSize: const Size(0, 46),
                            side: BorderSide(
                              color: AppColors.white.withValues(alpha: 0.38),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text('Details'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.icon,
    required this.value,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String value;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.lavenderBorder),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, size: 16, color: AppColors.primary),
                    const SizedBox(width: 5),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppColors.deepPlum,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.inkMuted,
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
