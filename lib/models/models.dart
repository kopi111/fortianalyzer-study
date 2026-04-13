class Flashcard {
  final String front;
  final String back;
  final String chapter;

  const Flashcard({
    required this.front,
    required this.back,
    required this.chapter,
  });
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String chapter;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.chapter,
  });
}

class StudyNote {
  final String chapter;
  final String title;
  final List<NoteTopic> topics;

  const StudyNote({
    required this.chapter,
    required this.title,
    required this.topics,
  });
}

class NoteTopic {
  final String heading;
  final String content;

  const NoteTopic({required this.heading, required this.content});
}
