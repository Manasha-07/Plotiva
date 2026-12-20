import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/story_category.dart';
import '../models/writing_prompt.dart';
import '../state/plotiva_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/prompt_card.dart';
import 'story_editor_screen.dart';

class PromptDetailScreen extends StatelessWidget {
  const PromptDetailScreen({super.key, required this.prompt});

  final WritingPrompt prompt;

  void _startWriting(BuildContext context, {String? starterText}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => StoryEditorScreen(
          linkedPrompt: prompt,
          initialContent: starterText,
        ),
      ),
    );
  }

  Future<void> _copyText(BuildContext context, String text, String msg) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _toggleFav(BuildContext context) async {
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
    final isFavorite = controller.isFavorite(prompt.id);
    final category = prompt.category;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 248,
            pinned: true,
            backgroundColor: category.gradient.first,
            foregroundColor: AppColors.white,
            actions: [
              IconButton(
                tooltip: 'Copy prompt',
                onPressed: () => _copyText(
                  context,
                  '${prompt.title}\n\n${prompt.promptText}',
                  'Prompt copied to clipboard',
                ),
                icon: const Icon(Icons.copy_rounded, size: 20),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: FavoriteIconButton(
                  isFavorite: isFavorite,
                  onPressed: () => _toggleFav(context),
                  onDark: true,
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: category.gradient,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -28,
                      right: -36,
                      child: Container(
                        width: 170,
                        height: 170,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.white.withValues(alpha: 0.09),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -44,
                      left: -24,
                      child: Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.softLilac.withValues(alpha: 0.14),
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(22, 62, 22, 22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _HeroBadge(
                                  icon: category.icon,
                                  label: category.label,
                                ),
                                _HeroBadge(
                                  icon: Icons.bolt_rounded,
                                  label: prompt.difficulty.label,
                                ),
                                _HeroBadge(
                                  icon: Icons.schedule_rounded,
                                  label: '${prompt.estimatedMinutes} min',
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Text(
                              prompt.title,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                                height: 1.18,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Goal: ~${prompt.estimatedWords} words · ${category.tagline}',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.lavenderSoft
                                    .withValues(alpha: 0.92),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 116),
            sliver: SliverList.list(
              children: [
                // Core Prompt Card
                FadeSlideIn(
                  child: _SectionCard(
                    icon: Icons.format_quote_rounded,
                    title: 'The Writing Prompt',
                    child: Text(
                      prompt.promptText,
                      style: const TextStyle(
                        fontSize: 16.5,
                        height: 1.62,
                        fontWeight: FontWeight.w500,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Detailed Description Card
                FadeSlideIn(
                  delayMs: 60,
                  child: _SectionCard(
                    icon: Icons.menu_book_rounded,
                    title: 'Detailed Direction',
                    child: Text(
                      prompt.description,
                      style: const TextStyle(
                        fontSize: 14.5,
                        height: 1.58,
                        color: AppColors.inkSecondary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Opening Examples
                FadeSlideIn(
                  delayMs: 110,
                  child: _SectionCard(
                    icon: Icons.auto_awesome_rounded,
                    title: 'Opening Examples',
                    subtitle: 'Tap any starter to open it in the story editor',
                    child: Column(
                      children: [
                        for (int i = 0; i < prompt.examples.length; i++) ...[
                          if (i > 0) const SizedBox(height: 12),
                          _ExampleTile(
                            index: i + 1,
                            text: prompt.examples[i],
                            onUse: () => _startWriting(
                              context,
                              starterText: '${prompt.examples[i]}\n\n',
                            ),
                            onCopy: () => _copyText(
                              context,
                              prompt.examples[i],
                              'Example copied to clipboard',
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Writing Tips
                FadeSlideIn(
                  delayMs: 160,
                  child: _SectionCard(
                    icon: Icons.lightbulb_outline_rounded,
                    title: 'Craft Tips',
                    child: Column(
                      children: prompt.tips.map((tip) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 6),
                                width: 7,
                                height: 7,
                                decoration: const BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 11),
                              Expanded(
                                child: Text(
                                  tip,
                                  style: const TextStyle(
                                    fontSize: 14.5,
                                    height: 1.5,
                                    color: AppColors.inkSecondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Keywords
                FadeSlideIn(
                  delayMs: 200,
                  child: _SectionCard(
                    icon: Icons.tag_rounded,
                    title: 'Mood & Keywords',
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: prompt.keywords.map((keyword) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.lavenderSoft,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.lavenderBorder),
                          ),
                          child: Text(
                            '#$keyword',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.deepPurple,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
          decoration: BoxDecoration(
            color: AppColors.white,
            border: const Border(
              top: BorderSide(color: AppColors.lavenderBorder),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.deepPlum.withValues(alpha: 0.06),
                blurRadius: 18,
                offset: const Offset(0, -6),
              ),
            ],
          ),
          child: Row(
            children: [
              OutlinedButton.icon(
                onPressed: () => _toggleFav(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor:
                      isFavorite ? AppColors.favorite : AppColors.primary,
                  side: BorderSide(
                    color: isFavorite
                        ? AppColors.favorite.withValues(alpha: 0.4)
                        : AppColors.lavenderBorder,
                    width: 1.4,
                  ),
                  minimumSize: const Size(0, 52),
                ),
                icon: Icon(
                  isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  size: 19,
                ),
                label: Text(isFavorite ? 'Saved' : 'Save'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryButtonGradient,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.25),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _startWriting(context),
                        borderRadius: BorderRadius.circular(16),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.edit_rounded,
                              size: 19,
                              color: AppColors.white,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Write This Story',
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroBadge extends StatelessWidget {
  const _HeroBadge({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13.5, color: AppColors.white),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.child,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.lavenderBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepPlum.withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.lavenderSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: AppColors.primary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 5),
            Text(
              subtitle!,
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.inkMuted,
              ),
            ),
          ],
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _ExampleTile extends StatelessWidget {
  const _ExampleTile({
    required this.index,
    required this.text,
    required this.onUse,
    required this.onCopy,
  });

  final int index;
  final String text;
  final VoidCallback onUse;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.lavenderMist,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.lavenderBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'EXAMPLE $index',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.9,
                  color: AppColors.primary,
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: onCopy,
                borderRadius: BorderRadius.circular(8),
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(
                    Icons.copy_rounded,
                    size: 16,
                    color: AppColors.inkMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '“$text”',
            style: const TextStyle(
              fontSize: 14.5,
              height: 1.56,
              fontStyle: FontStyle.italic,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: onUse,
              style: TextButton.styleFrom(
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: AppColors.lavenderBorder),
                ),
              ),
              icon: const Icon(Icons.edit_note_rounded, size: 17),
              label: const Text(
                'Use as starter',
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
