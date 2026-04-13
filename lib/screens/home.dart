import 'package:flutter/material.dart';
import 'flashcards.dart';
import 'quiz.dart';
import 'notes.dart';
import 'progress.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    width: 4,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE53935),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'FortiAnalyzer 7.6',
                          style: TextStyle(
                            color: Color(0xFFE53935),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.2,
                          ),
                        ),
                        Text(
                          'Analyst Study App',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Fortinet Certified Professional – Security Operations',
                style: TextStyle(color: Color(0xFF8899AA), fontSize: 13),
              ),
              const SizedBox(height: 36),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.95,
                  children: [
                    _ModeCard(
                      title: 'Flashcards',
                      subtitle: '${_countFlashcards()} cards',
                      icon: Icons.style_rounded,
                      gradient: const [Color(0xFF1565C0), Color(0xFF0D47A1)],
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const FlashcardsScreen())),
                    ),
                    _ModeCard(
                      title: 'Quiz',
                      subtitle: '${_countQuiz()} questions',
                      icon: Icons.quiz_rounded,
                      gradient: const [Color(0xFFB71C1C), Color(0xFF7F0000)],
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const QuizScreen())),
                    ),
                    _ModeCard(
                      title: 'Study Notes',
                      subtitle: 'Read + Voice',
                      icon: Icons.menu_book_rounded,
                      gradient: const [Color(0xFF1B5E20), Color(0xFF004D40)],
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const NotesScreen())),
                    ),
                    _ModeCard(
                      title: 'Progress',
                      subtitle: 'Track your study',
                      icon: Icons.bar_chart_rounded,
                      gradient: const [Color(0xFF4A148C), Color(0xFF311B92)],
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const ProgressScreen())),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D1B2A),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF1E3A5F)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, color: Color(0xFF4FC3F7), size: 18),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Study Notes includes voice reading (TTS). Tap the speaker icon in any chapter.',
                        style: TextStyle(color: Color(0xFF8899AA), fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  int _countFlashcards() {
    // returns number of flashcards from content
    return 46;
  }

  int _countQuiz() {
    return 36;
  }
}

class _ModeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradient;
  final VoidCallback onTap;

  const _ModeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: gradient.first.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: Colors.white, size: 36),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
