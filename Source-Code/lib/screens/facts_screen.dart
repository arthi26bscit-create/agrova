import 'package:material_ui/material_ui.dart';

class FactsScreen extends StatelessWidget {
  const FactsScreen({super.key});

  static const List<Map<String, String>> _facts = [
    {
      'title': 'Earthworms Help Soil Breathe',
      'fact': 'Earthworms dig tiny tunnels underground. These tunnels let air and rainwater reach plant roots.',
    },
    {
      'title': 'Neem Keeps Pests Away',
      'fact': 'Dried neem leaves protect stored rice and wheat from bugs. They work safely without chemicals.',
    },
    {
      'title': 'Bamboo Pipes Save Water',
      'fact': 'In Meghalaya, farmers use split bamboo pipes to water plants. Gravity moves the water without electricity.',
    },
    {
      'title': 'Millets Need Less Water',
      'fact': 'Traditional millets like ragi and kambu grow well in dry weather. They are also rich in iron and fiber.',
    },
    {
      'title': 'Healthy Soil Has Millions of Helpers',
      'fact': 'One spoon of healthy farm soil holds more tiny living helpers than people on Earth.',
    },
    {
      'title': 'Mixed Crops Protect Each Other',
      'fact': 'Growing beans next to maize helps the soil stay rich. Maize gives shade while beans add nutrients.',
    },
    {
      'title': 'Pongal Honors Farmers and Cattle',
      'fact': 'During Pongal, Tamil Nadu families thank the Sun, rain, and farm cattle for helping grow food.',
    },
    {
      'title': 'Farmers Feed Everyone',
      'fact': 'Every grain of rice on your plate started with a farmer’s patience, care, and hard work.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Farming Facts', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colorScheme.primary, const Color(0xFF4A7C59)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.lightbulb_outline, color: Colors.white, size: 26),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Did You Know?',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Fun, easy facts about soil, crops, water, and farmers.',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ..._facts.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final accent = index.isEven ? colorScheme.primary : colorScheme.secondary;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: accent.withValues(alpha: 0.14),
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: accent,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['title']!,
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: accent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item['fact']!,
                              style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
