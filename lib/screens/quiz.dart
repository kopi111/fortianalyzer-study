import 'package:flutter/material.dart';
import '../data/content.dart';
import '../models/models.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<QuizQuestion> _questions = [];
  int _currentIndex = 0;
  int? _selectedAnswer;
  bool _answered = false;
  int _score = 0;
  bool _quizComplete = false;
  String _selectedChapter = 'All';
  final List<bool?> _answers = [];

  final List<String> _chapters = [
    'All',
    'Ch01 – SOC Concepts',
    'Ch02 – Log Data Flow',
    'Ch03 – Events & Incidents',
    'Ch04 – FortiAI & Threat Hunting',
    'Ch05 – Reports',
    'Ch06 – Playbooks',
  ];

  @override
  void initState() {
    super.initState();
    _startQuiz();
  }

  void _startQuiz() {
    setState(() {
      _questions = _selectedChapter == 'All'
          ? (List.from(quizQuestions)..shuffle())
          : (quizQuestions.where((q) => q.chapter == _selectedChapter).toList()..shuffle());
      _currentIndex = 0;
      _selectedAnswer = null;
      _answered = false;
      _score = 0;
      _quizComplete = false;
      _answers.clear();
    });
  }

  void _selectAnswer(int index) {
    if (_answered) return;
    setState(() {
      _selectedAnswer = index;
      _answered = true;
      final correct = _questions[_currentIndex].correctIndex == index;
      if (correct) _score++;
      _answers.add(correct);
    });
  }

  void _next() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
        _answered = false;
      });
    } else {
      setState(() => _quizComplete = true);
    }
  }

  Color _optionColor(int index) {
    if (!_answered) return const Color(0xFF0D1B2A);
    final correct = _questions[_currentIndex].correctIndex;
    if (index == correct) return const Color(0xFF1B5E20);
    if (index == _selectedAnswer && index != correct) return const Color(0xFF7F0000);
    return const Color(0xFF0D1B2A);
  }

  Color _optionBorder(int index) {
    if (!_answered) {
      return index == _selectedAnswer
          ? const Color(0xFF1565C0)
          : const Color(0xFF1E3A5F);
    }
    final correct = _questions[_currentIndex].correctIndex;
    if (index == correct) return const Color(0xFF4CAF50);
    if (index == _selectedAnswer && index != correct) return const Color(0xFFE53935);
    return const Color(0xFF1E3A5F);
  }

  @override
  Widget build(BuildContext context) {
    if (_quizComplete) return _buildResults();

    final hasQuestions = _questions.isNotEmpty;
    final question = hasQuestions ? _questions[_currentIndex] : null;
    final progress = hasQuestions ? (_currentIndex + 1) / _questions.length : 0.0;

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        foregroundColor: Colors.white,
        title: const Text('Quiz Mode', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          if (hasQuestions)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Text(
                  'Score: $_score/${_currentIndex + (_answered ? 1 : 0)}',
                  style: const TextStyle(color: Color(0xFF4FC3F7)),
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          // Chapter filter
          SizedBox(
            height: 44,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              itemCount: _chapters.length,
              itemBuilder: (_, i) {
                final ch = _chapters[i];
                final selected = ch == _selectedChapter;
                return GestureDetector(
                  onTap: () {
                    setState(() => _selectedChapter = ch);
                    _startQuiz();
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: selected ? const Color(0xFFE53935) : const Color(0xFF0D1B2A),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected ? const Color(0xFFE53935) : const Color(0xFF1E3A5F),
                      ),
                    ),
                    child: Text(
                      ch,
                      style: TextStyle(
                        color: selected ? Colors.white : const Color(0xFF8899AA),
                        fontSize: 12,
                        fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          if (hasQuestions) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: const Color(0xFF1E3A5F),
                valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFE53935)),
                minHeight: 4,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    question!.chapter,
                    style: const TextStyle(color: Color(0xFF4FC3F7), fontSize: 12),
                  ),
                  Text(
                    '${_currentIndex + 1} of ${_questions.length}',
                    style: const TextStyle(color: Color(0xFF8899AA), fontSize: 12),
                  ),
                ],
              ),
            ),
          ],

          Expanded(
            child: hasQuestions
                ? SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Question
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0D1B2A),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFF1E3A5F)),
                          ),
                          child: Text(
                            question!.question,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              height: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Options
                        ...List.generate(question.options.length, (i) {
                          final letter = ['A', 'B', 'C', 'D'][i];
                          final isCorrect = _answered && i == question.correctIndex;
                          final isWrong = _answered && i == _selectedAnswer && i != question.correctIndex;
                          return GestureDetector(
                            onTap: () => _selectAnswer(i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: _optionColor(i),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: _optionBorder(i), width: 1.5),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 30,
                                    height: 30,
                                    decoration: BoxDecoration(
                                      color: _optionBorder(i).withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: isCorrect
                                          ? const Icon(Icons.check, color: Color(0xFF4CAF50), size: 16)
                                          : isWrong
                                              ? const Icon(Icons.close, color: Color(0xFFE53935), size: 16)
                                              : Text(
                                                  letter,
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      question.options[i],
                                      style: TextStyle(
                                        color: (isCorrect || isWrong) ? Colors.white : const Color(0xFFCCDDEE),
                                        fontSize: 14,
                                        height: 1.4,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),

                        // Explanation
                        if (_answered) ...[
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1B2838),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFF4FC3F7).withOpacity(0.4)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Row(
                                  children: [
                                    Icon(Icons.lightbulb_outline, color: Color(0xFF4FC3F7), size: 16),
                                    SizedBox(width: 6),
                                    Text(
                                      'Explanation',
                                      style: TextStyle(
                                        color: Color(0xFF4FC3F7),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  question.explanation,
                                  style: const TextStyle(
                                    color: Color(0xFFCCDDEE),
                                    fontSize: 13,
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _next,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFE53935),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                _currentIndex < _questions.length - 1 ? 'Next Question →' : 'See Results',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ],
                    ),
                  )
                : const Center(
                    child: Text(
                      'No questions for this chapter.',
                      style: TextStyle(color: Color(0xFF8899AA)),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    final total = _questions.length;
    final pct = total > 0 ? (_score / total * 100).round() : 0;
    final grade = pct >= 80
        ? '🎉 Excellent!'
        : pct >= 60
            ? '📚 Good – Keep studying!'
            : '💪 Needs more review';

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        foregroundColor: Colors.white,
        title: const Text('Quiz Results', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    pct >= 80
                        ? const Color(0xFF2E7D32)
                        : pct >= 60
                            ? const Color(0xFF1565C0)
                            : const Color(0xFFB71C1C),
                    const Color(0xFF0D1B2A),
                  ],
                ),
                border: Border.all(
                  color: pct >= 80
                      ? const Color(0xFF4CAF50)
                      : pct >= 60
                          ? const Color(0xFF2196F3)
                          : const Color(0xFFE53935),
                  width: 3,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$pct%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '$_score/$total',
                    style: const TextStyle(color: Color(0xFF8899AA), fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              grade,
              style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),

            // Answer review
            Expanded(
              child: ListView.builder(
                itemCount: _questions.length,
                itemBuilder: (_, i) {
                  final correct = i < _answers.length ? _answers[i] : null;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D1B2A),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: correct == true
                            ? const Color(0xFF4CAF50).withOpacity(0.5)
                            : const Color(0xFFE53935).withOpacity(0.5),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          correct == true ? Icons.check_circle : Icons.cancel,
                          color: correct == true ? const Color(0xFF4CAF50) : const Color(0xFFE53935),
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Q${i + 1}: ${_questions[i].question}',
                            style: const TextStyle(color: Color(0xFFCCDDEE), fontSize: 12),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _startQuiz,
                icon: const Icon(Icons.refresh),
                label: const Text('Retake Quiz', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE53935),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
