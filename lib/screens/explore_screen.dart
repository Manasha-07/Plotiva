import 'package:material_ui/material_ui.dart';

import '../models/story_category.dart';
import '../models/writing_prompt.dart';
import '../state/plotiva_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/category_chip.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/prompt_card.dart';
import 'prompt_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
    if (_searchController.text != controller.exploreSearchQuery) {
      _searchController.value = TextEditingValue(
        text: controller.exploreSearchQuery,
        selection: TextSelection.collapsed(
          offset: controller.exploreSearchQuery.length,
        ),
      );
    }

    final prompts = controller.filteredExplorePrompts;
    final selected = controller.selectedExploreCategory;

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
                  'Prompt Library',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${controller.allPrompts.length} original ideas across 7 genres',
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: AppColors.inkSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _searchController,
                  onChanged: controller.setExploreSearchQuery,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search titles, moods, keywords...',
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AppColors.primary,
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              controller.setExploreSearchQuery('');
                            },
                            icon: const Icon(
                              Icons.close_rounded,
                              color: AppColors.inkMuted,
                            ),
                          )
                        : null,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                CategoryFilterChip(
                  label: 'All',
                  icon: Icons.grid_view_rounded,
                  selected: selected == null,
                  onTap: () => controller.setExploreCategory(null),
                ),
                ...StoryCategory.values.map((category) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: CategoryFilterChip(
                      label: category.shortLabel,
                      icon: category.icon,
                      selected: selected == category,
                      onTap: () => controller.setExploreCategory(category),
                    ),
                  );
                }),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
            child: Row(
              children: [
                Text(
                  '${prompts.length} ${prompts.length == 1 ? 'prompt' : 'prompts'}'
                  '${selected != null ? ' in ${selected.label}' : ''}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.inkSecondary,
                  ),
                ),
                const Spacer(),
                if (selected != null || controller.exploreSearchQuery.isNotEmpty)
                  TextButton.icon(
                    onPressed: () {
                      _searchController.clear();
                      controller.clearExploreFilters();
                    },
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                    ),
                    icon: const Icon(Icons.filter_alt_off_rounded, size: 15),
                    label: const Text('Reset'),
                  ),
              ],
            ),
          ),
          Expanded(
            child: prompts.isEmpty
                ? EmptyStateView(
                    icon: Icons.search_off_rounded,
                    title: 'No matching prompts',
                    message:
                        'Try a broader keyword or switch back to all genres to keep discovering ideas.',
                    actionLabel: 'Show All Prompts',
                    onAction: () {
                      _searchController.clear();
                      controller.clearExploreFilters();
                    },
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 108),
                    itemCount: prompts.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final prompt = prompts[index];
                      return PromptCard(
                        prompt: prompt,
                        isFavorite: controller.isFavorite(prompt.id),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  PromptDetailScreen(prompt: prompt),
                            ),
                          );
                        },
                        onToggleFavorite: () => _toggleFav(context, prompt),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
