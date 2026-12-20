import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/prompts_data.dart';
import '../models/story.dart';
import '../models/story_category.dart';
import '../models/writing_prompt.dart';
import '../state/plotiva_controller.dart';
import '../theme/app_colors.dart';

class StoryEditorScreen extends StatefulWidget {
  const StoryEditorScreen({
    super.key,
    this.existingStory,
    this.linkedPrompt,
    this.initialContent,
  });

  final Story? existingStory;
  final WritingPrompt? linkedPrompt;
  final String? initialContent;

  @override
  State<StoryEditorScreen> createState() => _StoryEditorScreenState();
}

class _StoryEditorScreenState extends State<StoryEditorScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;
  late StoryCategory _category;

  String? _savedStoryId;
  WritingPrompt? _prompt;
  bool _promptExpanded = true;
  bool _hasUnsavedChanges = false;
  bool _isSaving = false;
  bool _justSaved = false;

  late String _lastSavedTitle;
  late String _lastSavedBody;
  late StoryCategory _lastSavedCategory;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingStory;
    _savedStoryId = existing?.id;
    _prompt = widget.linkedPrompt ??
        (existing?.promptId != null
            ? PromptsData.findById(existing!.promptId!)
            : null);

    final startTitle = existing?.title ?? widget.linkedPrompt?.title ?? '';
    final startBody = existing?.content ?? widget.initialContent ?? '';
    _category =
        existing?.category ?? widget.linkedPrompt?.category ?? StoryCategory.fantasy;

    _titleController = TextEditingController(text: startTitle);
    _bodyController = TextEditingController(text: startBody);

    _lastSavedTitle = existing?.title ?? '';
    _lastSavedBody = existing?.content ?? '';
    _lastSavedCategory = _category;

    _hasUnsavedChanges =
        existing == null && (startTitle.isNotEmpty || startBody.isNotEmpty);

    _titleController.addListener(_onTextChanged);
    _bodyController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    final dirty = _titleController.text != _lastSavedTitle ||
        _bodyController.text != _lastSavedBody ||
        _category != _lastSavedCategory;
    if (dirty != _hasUnsavedChanges || _justSaved) {
      setState(() {
        _hasUnsavedChanges = dirty;
        if (dirty) _justSaved = false;
      });
    } else {
      // Refresh word count bar live.
      setState(() {});
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  Future<bool> _saveStory({bool showFeedback = true}) async {
    final rawTitle = _titleController.text.trim();
    final rawBody = _bodyController.text;
    if (rawTitle.isEmpty && rawBody.trim().isEmpty) {
      if (showFeedback && mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text('Add a title or start writing before saving.'),
            ),
          );
      }
      return false;
    }

    setState(() => _isSaving = true);
    final controller = PlotivaScope.of(context);
    final saved = await controller.saveStory(
      existingId: _savedStoryId,
      title: rawTitle,
      content: rawBody,
      category: _category,
      promptId: _prompt?.id ?? widget.existingStory?.promptId,
      promptTitle: _prompt?.title ?? widget.existingStory?.promptTitle,
    );

    if (!mounted) return true;
    setState(() {
      _savedStoryId = saved.id;
      _lastSavedTitle = _titleController.text;
      _lastSavedBody = _bodyController.text;
      _lastSavedCategory = _category;
      _hasUnsavedChanges = false;
      _isSaving = false;
      _justSaved = true;
    });

    if (showFeedback) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Story saved to My Collection'),
            duration: Duration(milliseconds: 1600),
          ),
        );
    }
    return true;
  }

  Future<void> _confirmDelete() async {
    final id = _savedStoryId;
    if (id == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete this story?'),
          content: const Text(
            'This story will be permanently removed from local storage.',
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

    if (confirmed == true && mounted) {
      await PlotivaScope.of(context).deleteStory(id);
      if (!mounted) return;
      _hasUnsavedChanges = false;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Story deleted')));
    }
  }

  Future<bool> _handleExitRequest() async {
    if (!_hasUnsavedChanges) return true;
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Save changes?'),
          content: const Text(
            'You have unsaved edits in your story. Save before leaving?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop('discard'),
              child: const Text(
                'Discard',
                style: TextStyle(color: AppColors.danger),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop('stay'),
              child: const Text('Keep Writing'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop('save'),
              style: FilledButton.styleFrom(minimumSize: const Size(0, 42)),
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    if (result == 'discard') return true;
    if (result == 'save') {
      await _saveStory(showFeedback: false);
      return true;
    }
    return false;
  }

  void _pickCategory() {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.lavenderBorder,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Choose Genre',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 10,
                  children: StoryCategory.values.map((category) {
                    final selected = _category == category;
                    return ChoiceChip(
                      avatar: Icon(
                        category.icon,
                        size: 16,
                        color: selected ? AppColors.white : category.accentColor,
                      ),
                      label: Text(category.label),
                      selected: selected,
                      labelStyle: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: selected ? AppColors.white : AppColors.ink,
                      ),
                      onSelected: (_) {
                        setState(() {
                          _category = category;
                          _hasUnsavedChanges = true;
                          _justSaved = false;
                        });
                        Navigator.of(sheetContext).pop();
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _copyStory() async {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    final formatted = title.isEmpty ? body : '$title\n\n$body';
    if (formatted.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: formatted));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Story copied to clipboard')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final controller = PlotivaScope.of(context);
    final useSerif = controller.useSerifEditor;
    final wordCount = Story.countWords(_bodyController.text);
    final charCount = _bodyController.text.length;
    final goal = _prompt?.estimatedWords ?? 300;
    final progress = (wordCount / goal).clamp(0.0, 1.0);
    final readMin = wordCount == 0 ? 0 : (wordCount / 200).ceil();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final shouldPop = await _handleExitRequest();
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          surfaceTintColor: Colors.transparent,
          leading: IconButton(
            tooltip: 'Back',
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () async {
              final shouldPop = await _handleExitRequest();
              if (shouldPop && context.mounted) {
                Navigator.of(context).pop();
              }
            },
          ),
          titleSpacing: 0,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _savedStoryId == null ? 'New Story' : 'Edit Story',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              Text(
                _isSaving
                    ? 'Saving...'
                    : _hasUnsavedChanges
                        ? 'Unsaved changes'
                        : _justSaved
                            ? 'Saved locally'
                            : 'Offline draft ready',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: _hasUnsavedChanges
                      ? AppColors.primary
                      : AppColors.inkMuted,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: useSerif ? 'Switch to Sans font' : 'Switch to Serif font',
              onPressed: controller.toggleEditorFont,
              icon: Icon(
                Icons.text_fields_rounded,
                color: useSerif ? AppColors.primary : AppColors.inkSecondary,
              ),
            ),
            IconButton(
              tooltip: 'Copy story',
              onPressed: _copyStory,
              icon: const Icon(
                Icons.copy_rounded,
                size: 20,
                color: AppColors.inkSecondary,
              ),
            ),
            if (_savedStoryId != null)
              IconButton(
                tooltip: 'Delete story',
                onPressed: _confirmDelete,
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.danger,
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(right: 12, left: 4),
              child: FilledButton(
                onPressed: _isSaving ? null : () => _saveStory(),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 38),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Save',
                  style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(1),
            child: Divider(height: 1),
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Genre & Prompt Meta Row
                    Row(
                      children: [
                        InkWell(
                          onTap: _pickCategory,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: _category.softBackground,
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: AppColors.lavenderBorder),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _category.icon,
                                  size: 14,
                                  color: _category.accentColor,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  _category.label,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: _category.accentColor,
                                  ),
                                ),
                                const SizedBox(width: 3),
                                Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 16,
                                  color: _category.accentColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(),
                        if (_prompt != null)
                          TextButton.icon(
                            onPressed: () {
                              setState(
                                () => _promptExpanded = !_promptExpanded,
                              );
                            },
                            style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                            ),
                            icon: Icon(
                              _promptExpanded
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              size: 15,
                            ),
                            label: Text(
                              _promptExpanded ? 'Hide prompt' : 'Show prompt',
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                      ],
                    ),

                    // Collapsible Linked Prompt Card
                    if (_prompt != null)
                      AnimatedCrossFade(
                        duration: const Duration(milliseconds: 220),
                        crossFadeState: _promptExpanded
                            ? CrossFadeState.showFirst
                            : CrossFadeState.showSecond,
                        firstChild: Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(top: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.lavenderMist,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.lavenderBorder),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(
                                    Icons.auto_awesome_rounded,
                                    size: 13.5,
                                    color: AppColors.primary,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    'PROMPT REFERENCE',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.9,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _prompt!.promptText,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  height: 1.48,
                                  color: AppColors.inkSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        secondChild: const SizedBox.shrink(),
                      ),

                    const SizedBox(height: 16),

                    // Story Title Input
                    TextField(
                      controller: _titleController,
                      textCapitalization: TextCapitalization.sentences,
                      maxLines: null,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        height: 1.2,
                        fontFamily: useSerif ? 'serif' : null,
                        color: AppColors.ink,
                      ),
                      decoration: const InputDecoration(
                        hintText: 'Story title...',
                        hintStyle: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                          color: AppColors.softLilac,
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: 48,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppColors.lavenderSoft,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Story Body Writing Area
                    TextField(
                      controller: _bodyController,
                      textCapitalization: TextCapitalization.sentences,
                      keyboardType: TextInputType.multiline,
                      maxLines: null,
                      minLines: 14,
                      style: TextStyle(
                        fontSize: 16.5,
                        height: 1.72,
                        fontFamily: useSerif ? 'serif' : null,
                        color: AppColors.ink,
                      ),
                      decoration: const InputDecoration(
                        hintText:
                            'Begin your story here...\nLet your imagination wander freely. Everything stays saved offline on your device.',
                        hintStyle: TextStyle(
                          fontSize: 16,
                          height: 1.65,
                          color: AppColors.inkMuted,
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Live Stats & Goal Bar
            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
                decoration: const BoxDecoration(
                  color: AppColors.lavenderMist,
                  border: Border(
                    top: BorderSide(color: AppColors.lavenderBorder),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 4,
                        backgroundColor: AppColors.lavenderBorder,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          '$wordCount ${wordCount == 1 ? 'word' : 'words'}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.deepPurple,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '$charCount chars',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.inkMuted,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '~$readMin min read',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.inkMuted,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'Goal: $goal',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
