import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';
import '../data/content.dart';
import '../models/models.dart';

class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  List<Flashcard> _cards = [];
  int _currentIndex = 0;
  final Set<int> _knownCards = {};
  String _selectedChapter = 'All';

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
    _cards = List.from(flashcards)..shuffle();
  }

  void _filterByChapter(String chapter) {
    setState(() {
      _selectedChapter = chapter;
      _currentIndex = 0;
      _knownCards.clear();
      if (chapter == 'All') {
        _cards = List.from(flashcards)..shuffle();
      } else {
        _cards = flashcards.where((c) => c.chapter == chapter).toList()..shuffle();
      }
    });
  }

  void _markKnown() {
    setState(() {
      _knownCards.add(_currentIndex);
    });
    _next();
  }

  void _next() {
    if (_currentIndex < _cards.length - 1) {
      setState(() => _currentIndex++);
    }
  }

  void _prev() {
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasCards = _cards.isNotEmpty;
    final card = hasCards ? _cards[_currentIndex] : null;
    final progress = hasCards ? (_currentIndex + 1) / _cards.length : 0.0;

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        foregroundColor: Colors.white,
        title: const Text('Flashcards', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          if (hasCards)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Text(
                  '${_currentIndex + 1}/${_cards.length}',
                  style: const TextStyle(color: Color(0xFF8899AA)),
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
                  onTap: () => _filterByChapter(ch),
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

          // Progress bar
          if (hasCards)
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

          const SizedBox(height: 8),

          // Stats row
          if (hasCards)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    card!.chapter,
                    style: const TextStyle(color: Color(0xFF4FC3F7), fontSize: 12),
                  ),
                  Text(
                    '${_knownCards.length} known',
                    style: const TextStyle(color: Color(0xFF66BB6A), fontSize: 12),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 8),

          // Flip card
          Expanded(
            child: hasCards
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: FlipCard(
                      key: ValueKey(_currentIndex),
                      direction: FlipDirection.HORIZONTAL,
                      front: _CardFace(
                        label: 'QUESTION',
                        text: card!.front,
                        color: const Color(0xFF0D1B2A),
                        borderColor: const Color(0xFF1565C0),
                        isKnown: _knownCards.contains(_currentIndex),
                      ),
                      back: _CardFace(
                        label: 'ANSWER',
                        text: card.back,
                        color: const Color(0xFF0A1628),
                        borderColor: const Color(0xFFE53935),
                        isKnown: _knownCards.contains(_currentIndex),
                      ),
                    ),
                  )
                : const Center(
                    child: Text(
                      'No cards in this chapter.',
                      style: TextStyle(color: Color(0xFF8899AA)),
                    ),
                  ),
          ),

          // Hint
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Tap card to flip',
              style: TextStyle(color: Color(0xFF8899AA), fontSize: 12),
            ),
          ),

          // Navigation buttons
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _prev,
                    icon: const Icon(Icons.arrow_back, size: 18),
                    label: const Text('Prev'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Color(0xFF1E3A5F)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: hasCards ? _markKnown : null,
                    icon: const Icon(Icons.check, size: 18),
                    label: const Text('Got it!'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E7D32),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _next,
                    icon: const Icon(Icons.arrow_forward, size: 18),
                    label: const Text('Next'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Color(0xFF1E3A5F)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CardFace extends StatelessWidget {
  final String label;
  final String text;
  final Color color;
  final Color borderColor;
  final bool isKnown;

  const _CardFace({
    required this.label,
    required this.text,
    required this.color,
    required this.borderColor,
    required this.isKnown,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: borderColor.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          if (isKnown)
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Known',
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: borderColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      color: borderColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      text,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
