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

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final question = AgrovaData.quizQuestions[_currentIndex];
    setState(() {
      _selectedOption = index;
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
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _score >= 4 ? Icons.workspace_premium : Icons.eco,
                          size: 64,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Quiz Complete!',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'You scored $_score out of $total',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _score >= 4
                              ? 'Wonderful knowledge of traditional farming and local culture!'
                              : 'Keep exploring the traditions and try again to beat your best score.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 24),
                        FilledButton.icon(
                          onPressed: _restart,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Play Again'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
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
