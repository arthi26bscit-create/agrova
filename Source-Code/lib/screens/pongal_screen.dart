import 'package:material_ui/material_ui.dart';

class PongalScreen extends StatelessWidget {
  const PongalScreen({super.key});

  static const List<Map<String, String>> _fourDays = [
    {
      'title': 'Day 1: Bhogi Pongal',
      'detail':
          'Families clean their homes, harvest fresh crops, and thank Lord Indra for bringing seasonal rains that filled village ponds and watered the fields.',
    },
    {
      'title': 'Day 2: Thai Pongal',
      'detail':
          'Newly harvested rice, milk, and jaggery are boiled in a decorated clay pot until it overflows—a symbol of a rich harvest and gratitude to the Sun God.',
    },
    {
      'title': 'Day 3: Mattu Pongal',
      'detail':
          'Dedicated to cows and bulls that help farmers plough land and transport crops. Cattle are bathed, garlanded with flowers, and fed sweet Pongal.',
    },
    {
      'title': 'Day 4: Kaanum Pongal',
      'detail':
          'A day for families, friends, and farming neighbors to visit one another, share fresh sugarcane and harvest meals, and celebrate community bonds.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pongal Festival', style: TextStyle(fontWeight: FontWeight.bold)),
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
                    'assets/images/tamil_nadu_culture.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Image.asset(
                      'assets/images/harvest_festival.jpg',
                      fit: BoxFit.cover,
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
                          'TAMIL NADU • JANUARY',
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
                        'Celebrating Farmers & the Harvest',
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
            'Connection with Agriculture',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Pongal is Tamil Nadu’s most joyful harvest festival. The word "Pongal" means "to boil over," representing abundance after months of hard work in the paddy fields. It is a heartfelt thank-you to nature—the Sun, rain, soil, and farm cattle—for providing food.',
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
          const SizedBox(height: 18),
          Text(
            'The Four Days of Pongal',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ..._fourDays.map(
            (day) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        day['title']!,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        day['detail']!,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              height: 160,
              width: double.infinity,
              child: Image.asset(
                'assets/images/harvest_festival.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            color: colorScheme.secondaryContainer.withValues(alpha: 0.5),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.celebration_outlined, color: colorScheme.secondary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'When the sweet rice overflows from the clay pot, families joyfully shout "Pongalo Pongal!" to wish every farmer a healthy, abundant year ahead.',
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                    ),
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
