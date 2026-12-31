import 'package:material_ui/material_ui.dart';

import '../data/agrova_data.dart';

class QuizScreen extends StatefulWidget {
  final int bestScore;
  final ValueChanged<int> onScoreRecorded;

  const QuizScreen({
    super.key,
    required this.bestScore,
    required this.onScoreRecorded,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;
  final Map<int, int> _selectedAnswers = {};

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final question = AgrovaData.quizQuestions[_currentIndex];
    setState(() {
      _selectedOption = index;
      _selectedAnswers[_currentIndex] = index;
      if (index == question.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex + 1 < AgrovaData.quizQuestions.length) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      widget.onScoreRecorded(_score);
      setState(() => _finished = true);
    }
  }

  void _restart() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
      _selectedAnswers.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final total = AgrovaData.quizQuestions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Traditions Quiz', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Chip(
                avatar: const Icon(Icons.emoji_events_outlined, size: 16),
                label: Text('Best: ${widget.bestScore}/$total'),
              ),
            ),
          ),
        ],
      ),
      body: _finished
          ? ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                Card(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.45),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(
                          _score >= (total * 0.7).ceil()
                              ? Icons.workspace_premium
                              : Icons.eco,
                          size: 58,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Quiz Score',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Total Marks: $_score / $total (${((_score / total) * 100).round()}%)',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _score >= (total * 0.7).ceil()
                              ? 'Great job! You know traditional farming and culture well.'
                              : 'Good try! Review the correct answers below and try again.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 18),
                        FilledButton.icon(
                          onPressed: _restart,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Try Again'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Correct Answers Review',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                ...AgrovaData.quizQuestions.asMap().entries.map((entry) {
                  final i = entry.key;
                  final q = entry.value;
                  final picked = _selectedAnswers[i];
                  final gotIt = picked == q.correctIndex;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  gotIt ? Icons.check_circle : Icons.cancel,
                                  color: gotIt
                                      ? const Color(0xFF2E7D32)
                                      : colorScheme.error,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    '${i + 1}. ${q.question}',
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Correct Answer: ${q.options[q.correctIndex]}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: const Color(0xFF2E7D32),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: _restart,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try Quiz Again'),
                ),
              ],
            )
          : Builder(
              builder: (context) {
                final question = AgrovaData.quizQuestions[_currentIndex];
                final answered = _selectedOption != null;
                final isCorrect = answered && _selectedOption == question.correctIndex;

                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    LinearProgressIndicator(
                      value: (_currentIndex + 1) / total,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Question ${_currentIndex + 1} of $total',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      question.question,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ...question.options.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final text = entry.value;
                      Color? borderColor;
                      Color? fillColor;
                      if (answered) {
                        if (idx == question.correctIndex) {
                          borderColor = const Color(0xFF2E7D32);
                          fillColor = const Color(0xFF2E7D32).withValues(alpha: 0.12);
                        } else if (idx == _selectedOption) {
                          borderColor = colorScheme.error;
                          fillColor = colorScheme.error.withValues(alpha: 0.12);
                        }
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Card(
                          color: fillColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: BorderSide(
                              color: borderColor ?? colorScheme.outlineVariant.withValues(alpha: 0.5),
                              width: borderColor != null ? 1.8 : 1,
                            ),
                          ),
                          child: ListTile(
                            onTap: answered ? null : () => _selectOption(idx),
                            title: Text(text, style: theme.textTheme.bodyLarge),
                            trailing: answered && idx == question.correctIndex
                                ? const Icon(Icons.check_circle, color: Color(0xFF2E7D32))
                                : answered && idx == _selectedOption
                                    ? Icon(Icons.cancel, color: colorScheme.error)
                                    : null,
                          ),
                        ),
                      );
                    }),
                    if (answered) ...[
                      const SizedBox(height: 10),
                      Card(
                        color: colorScheme.secondaryContainer.withValues(alpha: 0.45),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isCorrect ? 'Correct!' : 'Good to know:',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(question.explanation),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: _nextQuestion,
                        child: Text(
                          _currentIndex + 1 < total ? 'Next Question' : 'See Results',
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
    );
  }
}
