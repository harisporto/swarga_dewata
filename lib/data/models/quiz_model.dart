class QuizModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String imagePath;
  final List<QuizQuestion> questions;
  final int timeLimitSeconds;
  final String difficulty;
  final int totalPoints;

  const QuizModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.imagePath,
    required this.questions,
    required this.timeLimitSeconds,
    required this.difficulty,
    required this.totalPoints,
  });

  int get questionCount => questions.length;
}

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String? imagePath;
  final int points;

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    this.imagePath,
    this.points = 10,
  });

  String get correctAnswer => options[correctIndex];
}

class QuizResult {
  final String quizId;
  final String quizTitle;
  final int score;
  final int totalQuestions;
  final int correctAnswers;
  final int timeTakenSeconds;
  final DateTime completedAt;
  final List<UserAnswer> answers;

  const QuizResult({
    required this.quizId,
    required this.quizTitle,
    required this.score,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.timeTakenSeconds,
    required this.completedAt,
    required this.answers,
  });

  double get percentage => totalQuestions > 0 ? (correctAnswers / totalQuestions) * 100 : 0;

  String get feedbackMessage {
    if (percentage >= 90) return 'Luar Biasa! Kamu adalah ahli wisata Bali sejati!';
    if (percentage >= 75) return 'Hebat! Pengetahuan Bali-mu sangat mengesankan!';
    if (percentage >= 60) return 'Bagus! Terus eksplorasi keindahan Bali!';
    if (percentage >= 40) return 'Cukup baik! Masih ada banyak yang bisa dipelajari!';
    return 'Jangan menyerah! Baca lebih banyak dan coba lagi!';
  }

  String get grade {
    if (percentage >= 90) return 'A';
    if (percentage >= 80) return 'B';
    if (percentage >= 70) return 'C';
    if (percentage >= 60) return 'D';
    return 'E';
  }

  Map<String, dynamic> toJson() {
    return {
      'quiz_id': quizId,
      'quiz_title': quizTitle,
      'score': score,
      'total_questions': totalQuestions,
      'correct_answers': correctAnswers,
      'time_taken_seconds': timeTakenSeconds,
      'completed_at': completedAt.toIso8601String(),
    };
  }

  factory QuizResult.fromJson(Map<String, dynamic> json) {
    return QuizResult(
      quizId: json['quiz_id'],
      quizTitle: json['quiz_title'],
      score: json['score'],
      totalQuestions: json['total_questions'],
      correctAnswers: json['correct_answers'],
      timeTakenSeconds: json['time_taken_seconds'],
      completedAt: DateTime.parse(json['completed_at']),
      answers: [],
    );
  }
}

class UserAnswer {
  final String questionId;
  final int selectedIndex;
  final bool isCorrect;
  final int timeTaken;

  const UserAnswer({
    required this.questionId,
    required this.selectedIndex,
    required this.isCorrect,
    required this.timeTaken,
  });
}