import 'package:material_ui/material_ui.dart';

import 'screens/about_screen.dart';
import 'screens/culture_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/quiz_screen.dart';
import 'services/bookmarks_service.dart';
import 'theme/app_theme.dart';

class AgrovaApp extends StatefulWidget {
  const AgrovaApp({super.key});

  @override
  State<AgrovaApp> createState() => _AgrovaAppState();
}

class _AgrovaAppState extends State<AgrovaApp> {
  final BookmarksService _bookmarksService = BookmarksService();
  int _selectedIndex = 0;
  Set<String> _bookmarkedIds = {};
  int _bestScore = 0;

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final ids = await _bookmarksService.loadBookmarks();
    final best = await _bookmarksService.loadBestScore();
    if (!mounted) return;
    setState(() {
      _bookmarkedIds = ids;
      _bestScore = best;
    });
  }

  Future<void> _toggleBookmark(String id) async {
    final next = Set<String>.from(_bookmarkedIds);
    if (!next.add(id)) {
      next.remove(id);
    }
    setState(() => _bookmarkedIds = next);
    await _bookmarksService.saveBookmarks(next);
  }

  Future<void> _recordScore(int score) async {
    if (score > _bestScore) {
      setState(() => _bestScore = score);
      await _bookmarksService.saveBestScore(score);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(
        bookmarkedIds: _bookmarkedIds,
        onToggleBookmark: _toggleBookmark,
        onNavigateTab: (index) => setState(() => _selectedIndex = index),
      ),
      ExploreScreen(
        bookmarkedIds: _bookmarkedIds,
        onToggleBookmark: _toggleBookmark,
        onOpenQuiz: () => setState(() => _selectedIndex = 3),
      ),
      const CultureScreen(),
      QuizScreen(
        bestScore: _bestScore,
        onScoreRecorded: _recordScore,
      ),
      AboutScreen(
        bookmarkedIds: _bookmarkedIds,
        onToggleBookmark: _toggleBookmark,
        onNavigateTab: (index) => setState(() => _selectedIndex = index),
      ),
    ];

    return MaterialApp(
      title: 'Agrova - Farming Traditions',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: screens),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.grass_outlined),
              selectedIcon: Icon(Icons.grass),
              label: 'Traditions',
            ),
            NavigationDestination(
              icon: Icon(Icons.celebration_outlined),
              selectedIcon: Icon(Icons.celebration),
              label: 'Culture',
            ),
            NavigationDestination(
              icon: Icon(Icons.quiz_outlined),
              selectedIcon: Icon(Icons.quiz),
              label: 'Quiz',
            ),
            NavigationDestination(
              icon: Icon(Icons.info_outline),
              selectedIcon: Icon(Icons.info),
              label: 'About',
            ),
          ],
        ),
      ),
    );
  }
}
