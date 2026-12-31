import 'package:material_ui/material_ui.dart';

import '../data/agrova_data.dart';
import 'harvesting_screen.dart';
import 'irrigation_screen.dart';
import 'ploughing_screen.dart';
import 'pongal_screen.dart';
import 'sowing_screen.dart';
import 'tradition_detail_screen.dart';

class _SearchResult {
  final String title;
  final String type;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _SearchResult({
    required this.title,
    required this.type,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });
}

class SearchScreen extends StatefulWidget {
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;

  const SearchScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<_SearchResult> _buildResults(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final results = <_SearchResult>[];

    // Traditions
    for (final item in AgrovaData.traditions) {
      final matches = q.isEmpty ||
          item.title.toLowerCase().contains(q) ||
          item.region.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q) ||
          item.summary.toLowerCase().contains(q);
      if (matches) {
        results.add(
          _SearchResult(
            title: item.title,
            type: 'Tradition',
            subtitle: '${item.region} • ${item.category}',
            icon: item.icon,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => TraditionDetailScreen(
                  tradition: item,
                  isBookmarked: widget.bookmarkedIds.contains(item.id),
                  onToggleBookmark: () => widget.onToggleBookmark(item.id),
                ),
              ),
            ),
          ),
        );
      }
    }

    // Core farming methods
    for (final method in AgrovaData.farmingMethods) {
      final title = method['title']!;
      final summary = method['summary']!;
      if (q.isEmpty || title.toLowerCase().contains(q) || summary.toLowerCase().contains(q)) {
        results.add(
          _SearchResult(
            title: title,
            type: 'Method',
            subtitle: summary,
            icon: title == 'Ploughing'
                ? Icons.agriculture_outlined
                : title == 'Sowing'
                    ? Icons.spa_outlined
                    : title == 'Watering'
                        ? Icons.water_drop_outlined
                        : Icons.grass_outlined,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => title == 'Ploughing'
                    ? const PloughingScreen()
                    : title == 'Sowing'
                        ? const SowingScreen()
                        : title == 'Watering'
                            ? const IrrigationScreen()
                            : const HarvestingScreen(),
              ),
            ),
          ),
        );
      }
    }

    // Harvest festivals
    for (final festival in AgrovaData.festivals) {
      if (q.isEmpty ||
          festival.name.toLowerCase().contains(q) ||
          festival.region.toLowerCase().contains(q) ||
          festival.description.toLowerCase().contains(q)) {
        results.add(
          _SearchResult(
            title: festival.name,
            type: 'Festival',
            subtitle: '${festival.region} • ${festival.month}',
            icon: Icons.celebration_outlined,
            onTap: () {
              if (festival.id == 'pongal') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const PongalScreen()),
                );
              }
            },
          ),
        );
      }
    }

    return results;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final results = _buildResults(context);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: true,
          onChanged: (value) => setState(() => _query = value),
          decoration: InputDecoration(
            hintText: 'Search traditions, Pongal, ploughing...',
            border: InputBorder.none,
            suffixIcon: _query.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _controller.clear();
                      setState(() => _query = '');
                    },
                  )
                : null,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            _query.trim().isEmpty
                ? 'All topics (${results.length})'
                : '${results.length} matching result${results.length == 1 ? '' : 's'}',
            style: theme.textTheme.labelLarge?.copyWith(color: colorScheme.secondary),
          ),
          const SizedBox(height: 10),
          if (results.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 48),
              child: Column(
                children: [
                  Icon(Icons.search_off, size: 48, color: colorScheme.outline),
                  const SizedBox(height: 8),
                  Text(
                    'No results found for "$_query".',
                    style: theme.textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          else
            ...results.map(
              (res) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    onTap: res.onTap,
                    leading: CircleAvatar(
                      backgroundColor: colorScheme.primaryContainer,
                      child: Icon(res.icon, color: colorScheme.primary),
                    ),
                    title: Text(res.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(
                      res.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Chip(
                      label: Text(res.type, style: const TextStyle(fontSize: 11)),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
