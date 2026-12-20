import 'package:material_ui/material_ui.dart';

import '../state/plotiva_controller.dart';
import '../theme/app_colors.dart';
import 'collection_screen.dart';
import 'explore_screen.dart';
import 'home_screen.dart';
import 'story_editor_screen.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  static const List<Widget> _pages = [
    HomeScreen(),
    ExploreScreen(),
    CollectionScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = PlotivaScope.of(context);
    final currentIndex = controller.currentTabIndex;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: currentIndex,
        children: _pages,
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: AppColors.primaryButtonGradient,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.34),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: FloatingActionButton.extended(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const StoryEditorScreen(),
              ),
            );
          },
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.white,
          elevation: 0,
          highlightElevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          icon: const Icon(Icons.edit_rounded, size: 20),
          label: const Text(
            'Write',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          border: const Border(
            top: BorderSide(color: AppColors.lavenderBorder, width: 1),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.deepPlum.withValues(alpha: 0.05),
              blurRadius: 18,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: currentIndex,
          onDestinationSelected: controller.setTabIndex,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore_rounded),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.bookmarks_outlined),
              selectedIcon: Icon(Icons.bookmarks_rounded),
              label: 'Collection',
            ),
          ],
        ),
      ),
    );
  }
}
