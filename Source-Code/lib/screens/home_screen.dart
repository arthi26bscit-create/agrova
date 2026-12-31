import 'package:material_ui/material_ui.dart';

import '../data/agrova_data.dart';
import '../models/tradition.dart';
import '../widgets/agrova_logo.dart';
import 'gallery_screen.dart';
import 'harvesting_screen.dart';
import 'irrigation_screen.dart';
import 'search_screen.dart';
import 'sowing_screen.dart';
import 'tradition_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;
  final ValueChanged<int> onNavigateTab;

  const HomeScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
    required this.onNavigateTab,
  });

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  void _openDetail(BuildContext context, TraditionItem item) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TraditionDetailScreen(
          tradition: item,
          isBookmarked: bookmarkedIds.contains(item.id),
          onToggleBookmark: () => onToggleBookmark(item.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final featured = AgrovaData.traditions.take(4).toList();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            // Welcome header with Agrova logo
            Row(
              children: [
                const AgrovaLogo(size: 52),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_greeting()}, Explorer',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Welcome to Agrova',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: 'Search Agrova',
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SearchScreen(
                          bookmarkedIds: bookmarkedIds,
                          onToggleBookmark: onToggleBookmark,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.search),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Hero real-world farming photo banner
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                children: [
                  SizedBox(
                    height: 210,
                    width: double.infinity,
                    child: Image.asset(
                      'assets/images/hero_terraces.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: colorScheme.primary,
                        child: const Center(
                          child: Icon(Icons.landscape, color: Colors.white, size: 56),
                        ),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.12),
                            Colors.black.withValues(alpha: 0.72),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 18,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Farming Traditions & Local Culture',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Wisdom planted by generations, living in every harvest.',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: () => onNavigateTab(1),
                          icon: const Icon(Icons.explore_outlined, size: 18),
                          label: const Text('Explore Practices'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // Quick navigation grid
            Text(
              'Quick Navigation',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _QuickNavCard(
                    icon: Icons.grass_outlined,
                    label: 'Traditions',
                    color: const Color(0xFF2F6B3B),
                    onTap: () => onNavigateTab(1),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickNavCard(
                    icon: Icons.celebration_outlined,
                    label: 'Culture',
                    color: const Color(0xFFC66B3D),
                    onTap: () => onNavigateTab(2),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickNavCard(
                    icon: Icons.quiz_outlined,
                    label: 'Quiz',
                    color: const Color(0xFF3E7B4F),
                    onTap: () => onNavigateTab(3),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickNavCard(
                    icon: Icons.info_outline,
                    label: 'About',
                    color: const Color(0xFF6D4C32),
                    onTap: () => onNavigateTab(4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Browse by Category (Crops, Tools, Irrigation, Harvesting)
            Text(
              'Browse by Category',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _CategoryTile(
                    icon: Icons.spa_outlined,
                    title: 'Crops',
                    subtitle: 'Seeds & planting',
                    color: const Color(0xFF2F6B3B),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const SowingScreen()),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _CategoryTile(
                    icon: Icons.handyman_outlined,
                    title: 'Tools',
                    subtitle: 'Traditional gear',
                    color: const Color(0xFF6D4C32),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const GalleryScreen()),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _CategoryTile(
                    icon: Icons.water_drop_outlined,
                    title: 'Irrigation',
                    subtitle: 'Wells & canals',
                    color: const Color(0xFF2F6B3B),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const IrrigationScreen()),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _CategoryTile(
                    icon: Icons.grass_outlined,
                    title: 'Harvesting',
                    subtitle: 'Collect & store',
                    color: const Color(0xFF6D4C32),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const HarvestingScreen()),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Visual story cards (real farming images)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Featured Highlights',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const GalleryScreen()),
                    );
                  },
                  child: const Text('Photo gallery'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 190,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _VisualHighlightCard(
                    imagePath: 'assets/images/bamboo_irrigation.jpg',
                    tag: 'WATER WISDOM',
                    title: 'Bamboo Drip Irrigation',
                    subtitle: 'Meghalaya • Gravity-fed springs',
                    onTap: () => _openDetail(
                      context,
                      AgrovaData.traditions.firstWhere((t) => t.id == 'bamboo_drip'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  _VisualHighlightCard(
                    imagePath: 'assets/images/harvest_festival.jpg',
                    tag: 'LOCAL CULTURE',
                    title: 'Harvest Festivals',
                    subtitle: 'Pongal, Onam, Bihu & more',
                    onTap: () => onNavigateTab(2),
                  ),
                  const SizedBox(width: 12),
                  _VisualHighlightCard(
                    imagePath: 'assets/images/hero_terraces.jpg',
                    tag: 'SOIL CARE',
                    title: 'Hillside Terraces',
                    subtitle: 'Contour beds & erosion control',
                    onTap: () => _openDetail(
                      context,
                      AgrovaData.traditions.firstWhere((t) => t.id == 'terrace'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Traditional practices list preview
            Text(
              'Start Learning',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...featured.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    onTap: () => _openDetail(context, item),
                    leading: CircleAvatar(
                      backgroundColor: item.accentColor.withValues(alpha: 0.14),
                      child: Icon(item.icon, color: item.accentColor),
                    ),
                    title: Text(
                      item.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('${item.region} • ${item.season}'),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: color.withValues(alpha: 0.14),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(fontSize: 11),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickNavCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickNavCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
          child: Column(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: color.withValues(alpha: 0.14),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VisualHighlightCard extends StatelessWidget {
  final String imagePath;
  final String tag;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _VisualHighlightCard({
    required this.imagePath,
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 240,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Material(
          color: theme.colorScheme.surfaceContainerHighest,
          child: InkWell(
            onTap: onTap,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: theme.colorScheme.primaryContainer,
                    child: const Center(child: Icon(Icons.image_outlined, size: 40)),
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.78),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 14,
                  right: 14,
                  bottom: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tag,
                        style: const TextStyle(
                          color: Color(0xFFFFE082),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(color: Colors.white70, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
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
