import 'package:material_ui/material_ui.dart';

import '../data/agrova_data.dart';
import 'tradition_detail_screen.dart';

class SavedScreen extends StatelessWidget {
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;

  const SavedScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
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
        title: const Text('Saved', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          if (savedItems.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  Icon(Icons.bookmark_border, size: 56, color: colorScheme.outline),
                  const SizedBox(height: 12),
                  Text(
                    'No saved traditions yet',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Tap the bookmark icon on any farming practice to keep it here for offline reading.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            )
          else
            ...savedItems.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: item.accentColor.withValues(alpha: 0.15),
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
          const SizedBox(height: 20),
          Card(
            color: colorScheme.primaryContainer.withValues(alpha: 0.45),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About Agrova – Farming Traditions',
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Agrova preserves and shares traditional farming wisdom, water-harvesting methods, seed-saving practices, and local harvest culture—all available offline.',
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
