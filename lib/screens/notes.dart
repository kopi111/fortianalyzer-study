import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../data/content.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final FlutterTts _tts = FlutterTts();

  bool _isPlaying = false;
  bool _isPaused = false;
  double _speechRate = 0.45;
  final double _pitch = 1.0;

  int _chapterIndex = 0;

  // Flat list of all (chapter, topic) pairs for sequential reading
  late final List<_ReadItem> _allItems;
  int _itemIndex = 0;

  @override
  void initState() {
    super.initState();
    _buildItemList();
    _initTts();
  }

  void _buildItemList() {
    _allItems = [];
    for (final note in studyNotes) {
      for (final topic in note.topics) {
        _allItems.add(_ReadItem(
          chapterTitle: note.title,
          chapter: note.chapter,
          heading: topic.heading,
          content: topic.content,
          chapterIndex: studyNotes.indexOf(note),
          topicIndex: note.topics.indexOf(topic),
        ));
      }
    }
  }

  Future<void> _initTts() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(_speechRate);
    await _tts.setPitch(_pitch);
    await _tts.setVolume(1.0);

    _tts.setStartHandler(() => setState(() => _isPlaying = true));
    _tts.setCompletionHandler(_onSectionComplete);
    _tts.setCancelHandler(() => setState(() {
          _isPlaying = false;
          _isPaused = false;
        }));
    _tts.setPauseHandler(() => setState(() {
          _isPlaying = false;
          _isPaused = true;
        }));
    _tts.setContinueHandler(() => setState(() {
          _isPlaying = true;
          _isPaused = false;
        }));
    _tts.setErrorHandler((msg) => setState(() {
          _isPlaying = false;
          _isPaused = false;
        }));
  }

  void _onSectionComplete() {
    if (!mounted) return;
    if (_itemIndex < _allItems.length - 1) {
      setState(() {
        _itemIndex++;
        _isPlaying = false;
      });
      _syncChapterTopic();
      // Short pause between sections, then auto-read next
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) _speakCurrent();
      });
    } else {
      setState(() {
        _isPlaying = false;
        _isPaused = false;
      });
    }
  }

  void _syncChapterTopic() {
    final item = _allItems[_itemIndex];
    _chapterIndex = item.chapterIndex;
  }

  String _buildSpeechText(_ReadItem item) {
    // Announce the section heading first, then read the cleaned content
    final heading = item.heading;
    final body = _cleanForSpeech(item.content);
    return '$heading. ... $body';
  }

  /// Converts formatted study-note text into natural, speakable prose.
  String _cleanForSpeech(String raw) {
    var text = raw;

    // ── Bullet points → pause + spoken naturally ──────────────────────────
    // "• Item" → ", Item"
    text = text.replaceAll(RegExp(r'\n\s*[•\-]\s*'), ', ');
    text = text.replaceAll(RegExp(r'^[•\-]\s*'), '');

    // ── Numbered lists: "1. Item" → "First, Item" etc. ────────────────────
    text = text.replaceAllMapped(
      RegExp(r'(?:^|\n)\s*(\d+)\.\s+'),
      (m) {
        final n = int.tryParse(m.group(1) ?? '') ?? 0;
        const ordinals = ['', 'First,', 'Second,', 'Third,', 'Fourth,', 'Fifth,', 'Sixth,', 'Seventh,', 'Eighth,'];
        final word = n < ordinals.length ? ordinals[n] : '${n}.';
        return ' $word ';
      },
    );

    // ── Section sub-labels (e.g. "ANALYZER MODE (Default):") ─────────────
    // Keep them but remove ALL CAPS by lowercasing words > 2 chars
    text = text.replaceAllMapped(
      RegExp(r'\b([A-Z]{3,})\b'),
      (m) => _toTitleCase(m.group(1)!),
    );

    // ── Technical abbreviations → spoken form ─────────────────────────────
    const abbrevs = {
      'SOC': 'Security Operations Center',
      'SIEM': 'sim',
      'SOAR': 'soar',
      'XDR': 'X D R',
      'TTP': 'T T P',
      'TTPs': 'T T Ps',
      'IOC': 'I O C',
      'IOCs': 'I O Cs',
      'CTEM': 'C T E M',
      'ADOM': 'A dom',
      'ADOMs': 'A doms',
      'GUI': 'G U I',
      'CLI': 'C L I',
      'TLS': 'T L S',
      'HA': 'H A',
      'API': 'A P I',
      'CEF': 'C E F',
      'UTM': 'U T M',
      'NAT': 'nat',
      'IPS': 'I P S',
      'ISAC': 'I sac',
      'ISACs': 'I sacs',
      'NIST': 'nist',
      'GDPR': 'G D P R',
      'HIPAA': 'hipaa',
      'SQL': 'sequel',
      'TCP': 'T C P',
      'UDP': 'U D P',
      'SSH': 'S S H',
      'FAZ': 'F A Z',
    };
    abbrevs.forEach((abbr, spoken) {
      text = text.replaceAll(RegExp('\\b$abbr\\b'), spoken);
    });

    // ── File extensions spoken naturally ──────────────────────────────────
    text = text.replaceAll('.log', ' dot log');
    text = text.replaceAll('.gz', ' dot G Z');

    // ── Remove colons at end of "label:" lines ────────────────────────────
    text = text.replaceAll(RegExp(r':\n'), '. ');
    text = text.replaceAll(RegExp(r':\s*$', multiLine: true), '. ');

    // ── Collapse multiple newlines → natural pause (period + space) ───────
    text = text.replaceAll(RegExp(r'\n{2,}'), '. ');
    text = text.replaceAll('\n', ', ');

    // ── Remove leftover special chars ─────────────────────────────────────
    text = text.replaceAll(RegExp(r'[•\-–—★]'), ' ');
    text = text.replaceAll(RegExp(r'[()]'), ' ');
    text = text.replaceAll(RegExp(r'\s{2,}'), ' ');

    // ── Fix double punctuation ────────────────────────────────────────────
    text = text.replaceAll(RegExp(r'[,\.]{2,}'), '.');
    text = text.replaceAll(', .', '.');
    text = text.replaceAll('..', '.');

    return text.trim();
  }

  String _toTitleCase(String s) {
    if (s.isEmpty) return s;
    return s[0].toUpperCase() + s.substring(1).toLowerCase();
  }

  Future<void> _speakCurrent() async {
    final item = _allItems[_itemIndex];
    final text = _buildSpeechText(item);
    await _tts.setSpeechRate(_speechRate);
    await _tts.setPitch(_pitch);
    await _tts.speak(text);
  }

  Future<void> _togglePlayPause() async {
    if (_isPlaying) {
      await _tts.pause();
    } else if (_isPaused) {
      // flutter_tts resume is not reliable on all platforms — re-speak from current
      await _speakCurrent();
    } else {
      await _speakCurrent();
    }
  }

  Future<void> _stop() async {
    await _tts.stop();
    setState(() {
      _isPlaying = false;
      _isPaused = false;
    });
  }

  Future<void> _playFromItem(int index) async {
    await _tts.stop();
    setState(() {
      _itemIndex = index;
      _syncChapterTopic();
      _isPlaying = false;
      _isPaused = false;
    });
    await Future.delayed(const Duration(milliseconds: 200));
    await _speakCurrent();
  }

  Future<void> _nextSection() async {
    if (_itemIndex < _allItems.length - 1) {
      await _tts.stop();
      setState(() {
        _itemIndex++;
        _syncChapterTopic();
        _isPlaying = false;
        _isPaused = false;
      });
      await Future.delayed(const Duration(milliseconds: 200));
      await _speakCurrent();
    }
  }

  Future<void> _prevSection() async {
    if (_itemIndex > 0) {
      await _tts.stop();
      setState(() {
        _itemIndex--;
        _syncChapterTopic();
        _isPlaying = false;
        _isPaused = false;
      });
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentItem = _allItems[_itemIndex];
    final currentNote = studyNotes[_chapterIndex];

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        foregroundColor: Colors.white,
        title: const Text('Study Notes + Voice', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          // ── Now Playing Banner ──────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: const Color(0xFF0A1628),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: _isPlaying
                        ? const Color(0xFFE53935).withOpacity(0.15)
                        : const Color(0xFF1E3A5F),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _isPlaying ? Icons.volume_up : Icons.volume_off,
                    color: _isPlaying ? const Color(0xFFE53935) : const Color(0xFF8899AA),
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentNote.title,
                        style: const TextStyle(color: Color(0xFF4FC3F7), fontSize: 11, fontWeight: FontWeight.w600),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        currentItem.heading,
                        style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Text(
                  '${_itemIndex + 1}/${_allItems.length}',
                  style: const TextStyle(color: Color(0xFF8899AA), fontSize: 12),
                ),
              ],
            ),
          ),

          // ── Playback Controls ────────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: const Color(0xFF0D1B2A),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Prev section
                    IconButton(
                      onPressed: _prevSection,
                      icon: const Icon(Icons.skip_previous_rounded, size: 32),
                      color: _itemIndex > 0 ? Colors.white : const Color(0xFF2A3A50),
                    ),
                    const SizedBox(width: 8),
                    // Play / Pause
                    GestureDetector(
                      onTap: _togglePlayPause,
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFFE53935), Color(0xFFB71C1C)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFE53935).withOpacity(0.35),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(
                          _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 36,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Next section
                    IconButton(
                      onPressed: _nextSection,
                      icon: const Icon(Icons.skip_next_rounded, size: 32),
                      color: _itemIndex < _allItems.length - 1 ? Colors.white : const Color(0xFF2A3A50),
                    ),
                    const SizedBox(width: 16),
                    // Stop
                    IconButton(
                      onPressed: _stop,
                      icon: const Icon(Icons.stop_rounded, size: 28),
                      color: const Color(0xFF8899AA),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                // Speed control
                Row(
                  children: [
                    const Icon(Icons.slow_motion_video, color: Color(0xFF8899AA), size: 16),
                    Expanded(
                      child: Slider(
                        value: _speechRate,
                        min: 0.2,
                        max: 0.9,
                        divisions: 7,
                        activeColor: const Color(0xFFE53935),
                        inactiveColor: const Color(0xFF1E3A5F),
                        onChanged: (v) async {
                          setState(() => _speechRate = v);
                          await _tts.setSpeechRate(v);
                        },
                      ),
                    ),
                    const Icon(Icons.fast_forward, color: Color(0xFF8899AA), size: 16),
                    const SizedBox(width: 6),
                    Text(
                      '${(_speechRate * 100).round()}%',
                      style: const TextStyle(color: Color(0xFF8899AA), fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ── Chapter List + Content ───────────────────────────────
          Expanded(
            child: Row(
              children: [
                // Left sidebar: chapters
                Container(
                  width: 56,
                  color: const Color(0xFF0A1628),
                  child: ListView.builder(
                    itemCount: studyNotes.length,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemBuilder: (_, i) {
                      final active = i == _chapterIndex;
                      return GestureDetector(
                        onTap: () {
                          // Jump to first topic of this chapter
                          final idx = _allItems.indexWhere((it) => it.chapterIndex == i);
                          if (idx >= 0) _playFromItem(idx);
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: active ? const Color(0xFFE53935) : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              '0${i + 1}',
                              style: TextStyle(
                                color: active ? Colors.white : const Color(0xFF8899AA),
                                fontSize: 12,
                                fontWeight: active ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Main content area
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      // Chapter header
                      Container(
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              currentNote.chapter,
                              style: const TextStyle(
                                color: Color(0xFF90CAF9),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              currentNote.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // All topics in current chapter
                      ...currentNote.topics.asMap().entries.map((entry) {
                        final tIdx = entry.key;
                        final topic = entry.value;
                        final globalIdx = _allItems.indexWhere(
                          (it) => it.chapterIndex == _chapterIndex && it.topicIndex == tIdx,
                        );
                        final isActive = globalIdx == _itemIndex;

                        return GestureDetector(
                          onTap: () => _playFromItem(globalIdx),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: isActive
                                  ? const Color(0xFF0D2340)
                                  : const Color(0xFF0D1B2A),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isActive
                                    ? const Color(0xFFE53935)
                                    : const Color(0xFF1E3A5F),
                                width: isActive ? 1.5 : 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Section header
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                  decoration: BoxDecoration(
                                    color: isActive
                                        ? const Color(0xFFE53935).withOpacity(0.12)
                                        : Colors.transparent,
                                    borderRadius: const BorderRadius.vertical(top: Radius.circular(13)),
                                  ),
                                  child: Row(
                                    children: [
                                      if (isActive && _isPlaying)
                                        const _AnimatedEqualizer()
                                      else
                                        Icon(
                                          isActive ? Icons.play_circle_filled : Icons.play_circle_outline,
                                          color: isActive
                                              ? const Color(0xFFE53935)
                                              : const Color(0xFF8899AA),
                                          size: 20,
                                        ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          topic.heading,
                                          style: TextStyle(
                                            color: isActive ? Colors.white : const Color(0xFFCCDDEE),
                                            fontWeight: isActive ? FontWeight.bold : FontWeight.w600,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Content
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                                  child: Text(
                                    topic.content,
                                    style: TextStyle(
                                      color: isActive
                                          ? const Color(0xFFDDEEFF)
                                          : const Color(0xFF8899AA),
                                      fontSize: 13,
                                      height: 1.7,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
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

// ── Data holder ────────────────────────────────────────────────────────────────

class _ReadItem {
  final String chapterTitle;
  final String chapter;
  final String heading;
  final String content;
  final int chapterIndex;
  final int topicIndex;

  _ReadItem({
    required this.chapterTitle,
    required this.chapter,
    required this.heading,
    required this.content,
    required this.chapterIndex,
    required this.topicIndex,
  });
}

// ── Animated equalizer bars (now-playing indicator) ──────────────────────────

class _AnimatedEqualizer extends StatefulWidget {
  const _AnimatedEqualizer();

  @override
  State<_AnimatedEqualizer> createState() => _AnimatedEqualizerState();
}

class _AnimatedEqualizerState extends State<_AnimatedEqualizer>
    with TickerProviderStateMixin {
  late final List<AnimationController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(3, (i) {
      final c = AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 300 + i * 100),
      )..repeat(reverse: true);
      return c;
    });
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(3, (i) {
          return AnimatedBuilder(
            animation: _controllers[i],
            builder: (_, __) => Container(
              width: 4,
              height: 6 + _controllers[i].value * 10,
              decoration: BoxDecoration(
                color: const Color(0xFFE53935),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }
}
