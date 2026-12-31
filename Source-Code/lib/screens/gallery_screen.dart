import 'package:material_ui/material_ui.dart';

class _GalleryPhoto {
  final String title;
  final String category;
  final String caption;
  final String imagePath;

  const _GalleryPhoto({
    required this.title,
    required this.category,
    required this.caption,
    required this.imagePath,
  });
}

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  static const List<String> _categories = ['All', 'Farmers', 'Fields', 'Crops', 'Tools'];

  static const List<_GalleryPhoto> _photos = [
    _GalleryPhoto(
      title: 'Harvesting Golden Paddy',
      category: 'Farmers',
      caption: 'Traditional farmers harvesting ripe rice stalks by hand with sickles.',
      imagePath: 'assets/images/traditional_harvesting.jpg',
    ),
    _GalleryPhoto(
      title: 'Ploughing with Oxen',
      category: 'Farmers',
      caption: 'Guiding a wooden plough pulled by oxen across fertile morning soil.',
      imagePath: 'assets/images/traditional_ploughing.jpg',
    ),
    _GalleryPhoto(
      title: 'Sunrise Rice Terraces',
      category: 'Fields',
      caption: 'Stepped green mountain fields holding rainwater without erosion.',
      imagePath: 'assets/images/hero_terraces.jpg',
    ),
    _GalleryPhoto(
      title: 'Bamboo Drip Irrigation',
      category: 'Fields',
      caption: 'Gravity-fed split bamboo channels watering hillside farms.',
      imagePath: 'assets/images/bamboo_irrigation.jpg',
    ),
    _GalleryPhoto(
      title: 'Sowing Heirloom Seeds',
      category: 'Crops',
      caption: 'Planting sun-dried golden grain seeds into neat moist furrows.',
      imagePath: 'assets/images/traditional_sowing.jpg',
    ),
    _GalleryPhoto(
      title: 'Harvest Abundance',
      category: 'Crops',
      caption: 'Freshly harvested paddy rice, sugarcane stalks, and clay pots.',
      imagePath: 'assets/images/harvest_festival.jpg',
    ),
    _GalleryPhoto(
      title: 'Traditional Farming Tools',
      category: 'Tools',
      caption: 'Curved sickles, woven bamboo winnowing baskets, hand hoes, and clay seed pots.',
      imagePath: 'assets/images/farming_tools.jpg',
    ),
    _GalleryPhoto(
      title: 'Pongal Courtyard',
      category: 'Crops',
      caption: 'Tamil Nadu harvest pot tied with fresh turmeric leaves and sugarcane.',
      imagePath: 'assets/images/tamil_nadu_culture.jpg',
    ),
  ];

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _selectedCategory == 'All'
        ? GalleryScreen._photos
        : GalleryScreen._photos.where((p) => p.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Farming Gallery', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Text(
            'Explore real-time-style pictures of traditional farmers, green fields, fresh crops, and classic farming tools.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: GalleryScreen._categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = GalleryScreen._categories[index];
                return ChoiceChip(
                  label: Text(category),
                  selected: _selectedCategory == category,
                  onSelected: (_) => setState(() => _selectedCategory = category),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          ...filtered.map(
            (photo) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        SizedBox(
                          height: 200,
                          width: double.infinity,
                          child: Image.asset(
                            photo.imagePath,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: theme.colorScheme.primaryContainer,
                              child: const Center(
                                child: Icon(Icons.image_outlined, size: 48),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 10,
                          left: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.6),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              photo.category,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            photo.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            photo.caption,
                            style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
                          ),
                        ],
                      ),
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
