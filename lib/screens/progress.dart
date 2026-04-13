import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/content.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  final Map<String, bool> _completed = {};
  int _bestScore = 0;

  final List<String> _chapters = [
    'Ch01 – SOC Concepts',
    'Ch02 – Log Data Flow',
    'Ch03 – Events & Incidents',
    'Ch04 – FortiAI & Threat Hunting',
    'Ch05 – Reports',
    'Ch06 – Playbooks',
    'Supplementary – FortiOS Logging',
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      for (final ch in _chapters) {
        _completed[ch] = prefs.getBool('done_$ch') ?? false;
      }
      _bestScore = prefs.getInt('bestScore') ?? 0;
    });
  }

  Future<void> _toggle(String chapter) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _completed[chapter] = !(_completed[chapter] ?? false);
    });
    await prefs.setBool('done_$chapter', _completed[chapter]!);
  }

  Future<void> _reset() async {
    final prefs = await SharedPreferences.getInstance();
    for (final ch in _chapters) {
      await prefs.remove('done_$ch');
    }
    await prefs.remove('bestScore');
    await prefs.remove('quizAttempts');
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final done = _completed.values.where((v) => v).length;
    final total = _chapters.length;
    final pct = total > 0 ? done / total : 0.0;

    final flashTotal = flashcards.length;
    final quizTotal = quizQuestions.length;

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        foregroundColor: Colors.white,
        title: const Text('Study Progress', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            color: const Color(0xFF8899AA),
            onPressed: () async {
              final ok = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  backgroundColor: const Color(0xFF0D1B2A),
                  title: const Text('Reset Progress', style: TextStyle(color: Colors.white)),
                  content: const Text('Clear all progress?', style: TextStyle(color: Color(0xFF8899AA))),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
                    TextButton(onPressed: () => Navigator.pop(context, true),
                        child: const Text('Reset', style: TextStyle(color: Color(0xFFE53935)))),
                  ],
                ),
              );
              if (ok == true) _reset();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall progress circle
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 130,
                    height: 130,
                    child: CircularProgressIndicator(
                      value: pct,
                      strokeWidth: 10,
                      backgroundColor: const Color(0xFF1E3A5F),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        pct == 1.0 ? const Color(0xFF4CAF50) : const Color(0xFFE53935),
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        '${(pct * 100).round()}%',
                        style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '$done/$total chapters',
                        style: const TextStyle(color: Color(0xFF8899AA), fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Stats row
            Row(
              children: [
                _StatCard(label: 'Flashcards', value: '$flashTotal', icon: Icons.style_rounded, color: const Color(0xFF1565C0)),
                const SizedBox(width: 12),
                _StatCard(label: 'Quiz Qs', value: '$quizTotal', icon: Icons.quiz_rounded, color: const Color(0xFFB71C1C)),
                const SizedBox(width: 12),
                _StatCard(label: 'Best Score', value: '$_bestScore%', icon: Icons.emoji_events, color: const Color(0xFF4A148C)),
              ],
            ),

            const SizedBox(height: 28),

            const Text(
              'CHAPTERS',
              style: TextStyle(
                color: Color(0xFF8899AA),
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 12),

            ...studyNotes.map((note) {
              final done = _completed[note.chapter] ?? false;
              final topicCount = note.topics.length;
              return GestureDetector(
                onTap: () => _toggle(note.chapter),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D1B2A),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: done ? const Color(0xFF4CAF50).withOpacity(0.6) : const Color(0xFF1E3A5F),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: done
                              ? const Color(0xFF2E7D32)
                              : const Color(0xFF1E3A5F),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          done ? Icons.check : Icons.menu_book_outlined,
                          color: done ? Colors.white : const Color(0xFF8899AA),
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              note.chapter,
                              style: TextStyle(
                                color: done ? const Color(0xFF4CAF50) : const Color(0xFF4FC3F7),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              note.title,
                              style: TextStyle(
                                color: done ? Colors.white : const Color(0xFFCCDDEE),
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '$topicCount sections',
                              style: const TextStyle(color: Color(0xFF8899AA), fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        done ? 'Done' : 'Tap to mark',
                        style: TextStyle(
                          color: done ? const Color(0xFF4CAF50) : const Color(0xFF8899AA),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 20),

            if (done == total)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1B5E20), Color(0xFF004D40)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  children: [
                    Text('🎉', style: TextStyle(fontSize: 36)),
                    SizedBox(height: 8),
                    Text(
                      'All chapters complete!',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'You\'re ready for the FortiAnalyzer Analyst exam.',
                      style: TextStyle(color: Color(0xFFA5D6A7), fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(color: Color(0xFF8899AA), fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
