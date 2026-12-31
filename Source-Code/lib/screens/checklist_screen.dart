import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  static const String _prefsKey = 'agrova_completed_activities';

  static const List<Map<String, String>> _activities = [
    {
      'id': 'act_compost',
      'title': 'Start a Leaf Compost Bin',
      'detail': 'Collect dry leaves and kitchen scraps to make natural soil food.',
    },
    {
      'id': 'act_seeds',
      'title': 'Save Local Seeds',
      'detail': 'Dry seeds from a healthy fruit or vegetable in sunlight and store in a jar.',
    },
    {
      'id': 'act_neem',
      'title': 'Learn About Neem Protection',
      'detail': 'See how dried neem leaves keep grains safe without chemicals.',
    },
    {
      'id': 'act_water',
      'title': 'Save Rainwater',
      'detail': 'Place a small bucket outside during rain to water house plants.',
    },
    {
      'id': 'act_millet',
      'title': 'Try a Traditional Millet Meal',
      'detail': 'Eat a dish made from ragi, kambu, or another hardy local millet.',
    },
    {
      'id': 'act_elder',
      'title': 'Talk to a Farmer or Elder',
      'detail': 'Ask how crops were ploughed, sown, or harvested in the past.',
    },
    {
      'id': 'act_pongal',
      'title': 'Explore a Harvest Festival',
      'detail': 'Read about Pongal, Onam, Bihu, or Nuakhai in the Culture tab.',
    },
    {
      'id': 'act_quiz',
      'title': 'Complete the Agrova Quiz',
      'detail': 'Test your traditional farming knowledge and review the answers.',
    },
  ];

  Set<String> _completedIds = {};

  @override
  void initState() {
    super.initState();
    _loadCompleted();
  }

  Future<void> _loadCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_prefsKey) ?? const [];
    if (!mounted) return;
    setState(() => _completedIds = saved.toSet());
  }

  Future<void> _toggleActivity(String id) async {
    final next = Set<String>.from(_completedIds);
    if (!next.add(id)) {
      next.remove(id);
    }
    setState(() => _completedIds = next);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_prefsKey, next.toList());
  }

  Future<void> _resetAll() async {
    setState(() => _completedIds = {});
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final total = _activities.length;
    final done = _completedIds.length;
    final progress = total == 0 ? 0.0 : done / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity Checklist', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          if (done > 0)
            IconButton(
              tooltip: 'Reset checklist',
              onPressed: _resetAll,
              icon: const Icon(Icons.refresh),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Card(
            color: colorScheme.primaryContainer.withValues(alpha: 0.45),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Your Progress',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '$done / $total done',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ..._activities.map((item) {
            final id = item['id']!;
            final isDone = _completedIds.contains(id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: CheckboxListTile(
                  value: isDone,
                  onChanged: (_) => _toggleActivity(id),
                  activeColor: colorScheme.primary,
                  title: Text(
                    item['title']!,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      decoration: isDone ? TextDecoration.lineThrough : null,
                      color: isDone ? colorScheme.onSurfaceVariant : null,
                    ),
                  ),
                  subtitle: Text(
                    item['detail']!,
                    style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
