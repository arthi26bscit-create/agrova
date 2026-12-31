import 'package:material_ui/material_ui.dart';

class SowingScreen extends StatelessWidget {
  const SowingScreen({super.key});

  static const List<Map<String, String>> _selectionSteps = [
    {
      'title': '1. Picking the Best Plants',
      'detail':
          'During the previous harvest, farmers choose strong, disease-free plants that gave full, healthy grains.',
    },
    {
      'title': '2. Drying & Cleaning',
      'detail':
          'Seeds are sun-dried on woven mats and winnowed in the breeze to blow away husks, dust, and light damaged grains.',
    },
    {
      'title': '3. Natural Protection',
      'detail':
          'Saved seeds are stored in clay pots or jute sacks with dried neem leaves and wood ash to keep insects away naturally.',
    },
  ];

  static const List<Map<String, String>> _plantingSteps = [
    {
      'title': '1. Watering Test & Soaking',
      'detail':
          'Some seeds are soaked in clean water overnight so they wake up quickly and sprout evenly once planted.',
    },
    {
      'title': '2. Making Neat Furrows',
      'detail':
          'Using a wooden plough or simple hand hoe, farmers draw shallow straight lines in the moist, leveled soil.',
    },
    {
      'title': '3. Dropping the Seeds',
      'detail':
          'Seeds are scattered gently by hand (broadcasting) or dropped evenly through a traditional bamboo funnel tied to the plough.',
    },
    {
      'title': '4. Covering Lightly',
      'detail':
          'A thin layer of soft soil is brushed over the seeds to protect them from birds and hot sunlight while keeping them moist.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Traditional Seed Sowing', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              children: [
                SizedBox(
                  height: 220,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/traditional_sowing.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: colorScheme.primary,
                      child: const Center(
                        child: Icon(Icons.spa_outlined, color: Colors.white, size: 56),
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
                          Colors.black.withValues(alpha: 0.1),
                          Colors.black.withValues(alpha: 0.78),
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
                          'SEED SELECTION & PLANTING',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'From Good Seeds to Healthy Crops',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'How Seeds Are Selected',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ..._selectionSteps.map(
            (step) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                color: colorScheme.primaryContainer.withValues(alpha: 0.4),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step['title']!,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        step['detail']!,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'How Seeds Are Planted',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ..._plantingSteps.map(
            (step) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step['title']!,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: colorScheme.secondary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        step['detail']!,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                      ),
                    ],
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
