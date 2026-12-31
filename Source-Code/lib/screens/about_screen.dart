import 'package:material_ui/material_ui.dart';

import '../data/agrova_data.dart';
import '../widgets/agrova_logo.dart';
import 'checklist_screen.dart';
import 'facts_screen.dart';
import 'tradition_detail_screen.dart';

class AboutScreen extends StatelessWidget {
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;
  final ValueChanged<int> onNavigateTab;

  const AboutScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
    required this.onNavigateTab,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final savedItems = AgrovaData.traditions
        .where((item) => bookmarkedIds.contains(item.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('About Agrova', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                children: [
                  const AgrovaLogo(size: 76),
                  const SizedBox(height: 14),
                  Text(
                    'Agrova',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Farming Traditions & Local Culture',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Chip(
                    label: const Text('Version 1.0.0 • Offline Ready'),
                    backgroundColor: colorScheme.primaryContainer,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Agrova – Farming Traditions is an educational Android app designed to teach students and curious readers about traditional farming methods, local culture, and sustainable village practices in simple English.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            color: colorScheme.primaryContainer.withValues(alpha: 0.45),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.volunteer_activism_outlined, color: colorScheme.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Why Preserve Farming Traditions?',
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Traditional farming protects soil health, saves rainwater, respects nature, and keeps local harvest culture alive. Sharing this wisdom helps future generations grow food wisely and thank our farmers.',
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Explore Sections',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.grass_outlined, color: colorScheme.primary),
                  title: const Text('Traditions'),
                  subtitle: const Text('Water harvesting, soil care, crops & seeds'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => onNavigateTab(1),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.celebration_outlined, color: colorScheme.secondary),
                  title: const Text('Culture'),
                  subtitle: const Text('Local harvest festivals and community stories'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => onNavigateTab(2),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.quiz_outlined, color: colorScheme.primary),
                  title: const Text('Quiz'),
                  subtitle: const Text('Test your knowledge with instant explanations'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => onNavigateTab(3),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.lightbulb_outline, color: colorScheme.secondary),
                  title: const Text('Farming Facts'),
                  subtitle: const Text('Short, fun facts about agriculture and farmers'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const FactsScreen()),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.checklist_outlined, color: colorScheme.primary),
                  title: const Text('Activity Checklist'),
                  subtitle: const Text('Track simple farming tradition activities'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const ChecklistScreen()),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Saved Traditions (${savedItems.length})',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          if (savedItems.isEmpty)
            Card(
              color: colorScheme.secondaryContainer.withValues(alpha: 0.45),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Bookmark any farming practice in the Traditions tab to keep it here for quick offline reading.',
                ),
              ),
            )
          else
            ...savedItems.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: item.accentColor.withValues(alpha: 0.14),
                      child: Icon(item.icon, color: item.accentColor),
                    ),
                    title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('${item.region} • ${item.category}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.bookmark_remove_outlined),
                      onPressed: () => onToggleBookmark(item.id),
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => TraditionDetailScreen(
                            tradition: item,
                            isBookmarked: true,
                            onToggleBookmark: () => onToggleBookmark(item.id),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
