import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/quiz_model.dart';
import '../../../data/repositories/quiz_repository.dart';
import '../../../data/repositories/auth_repository.dart';

class QuizPlayScreen extends StatefulWidget {
  final QuizModel quiz;

  const QuizPlayScreen({super.key, required this.quiz});

  @override
  State<QuizPlayScreen> createState() => _QuizPlayScreenState();
}

class _QuizPlayScreenState extends State<QuizPlayScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  int _selectedAnswer = -1;
  bool _isAnswered = false;
  int _score = 0;
  int _timeLeft = 0;
  Timer? _timer;
  late AnimationController _progressController;
  final List<UserAnswer> _answers = [];
  int _questionStartTime = 0;

  @override
  void initState() {
    super.initState();
    _timeLeft = widget.quiz.timeLimitSeconds;
    _progressController = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.quiz.timeLimitSeconds),
    )..forward();
    _startTimer();
    _questionStartTime = _timeLeft;
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_timeLeft <= 0) {
        t.cancel();
        _finishQuiz();
        return;
      }
      setState(() => _timeLeft--);
    });
  }

  void _selectAnswer(int index) {
    if (_isAnswered) return;
    final question = widget.quiz.questions[_currentIndex];
    final isCorrect = index == question.correctIndex;
    final timeTaken = _questionStartTime - _timeLeft;

    _answers.add(UserAnswer(
      questionId: question.id,
      selectedIndex: index,
      isCorrect: isCorrect,
      timeTaken: timeTaken,
    ));

    setState(() {
      _selectedAnswer = index;
      _isAnswered = true;
      if (isCorrect) _score += question.points;
    });
  }

  void _nextQuestion() {
    if (_currentIndex < widget.quiz.questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = -1;
        _isAnswered = false;
        _questionStartTime = _timeLeft;
      });
    } else {
      _finishQuiz();
    }
  }

  void _finishQuiz() {
    _timer?.cancel();
    final timeTaken = widget.quiz.timeLimitSeconds - _timeLeft;
    final totalQuestions = widget.quiz.questions.length;
    final correctAnswers = _answers.where((a) => a.isCorrect).length;

    final result = QuizResult(
      quizId: widget.quiz.id,
      quizTitle: widget.quiz.title,
      score: _score,
      totalQuestions: totalQuestions,
      correctAnswers: correctAnswers,
      timeTakenSeconds: timeTaken,
      completedAt: DateTime.now(),
      answers: _answers,
    );

    context.read<QuizRepository>().saveQuizResult(result);
    context.read<AuthRepository>().incrementQuizCount(_score);

    Navigator.pushReplacementNamed(
      context,
      AppRoutes.quizResult,
      arguments: {
        'score': _score,
        'totalQuestions': totalQuestions,
        'quizTitle': widget.quiz.title,
        'answers': _answers,
      },
    );
  }

  Color _getOptionColor(int index) {
    if (!_isAnswered) return Colors.white;
    final question = widget.quiz.questions[_currentIndex];
    if (index == question.correctIndex) return AppColors.success.withOpacity(0.15);
    if (index == _selectedAnswer) return AppColors.error.withOpacity(0.15);
    return Colors.white;
  }

  Color _getOptionBorderColor(int index) {
    if (!_isAnswered) {
      return index == _selectedAnswer ? AppColors.primary : AppColors.divider;
    }
    final question = widget.quiz.questions[_currentIndex];
    if (index == question.correctIndex) return AppColors.success;
    if (index == _selectedAnswer) return AppColors.error;
    return AppColors.divider;
  }

  String _formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  void dispose() {
    _timer?.cancel();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.quiz.questions[_currentIndex];
    final progress = (_currentIndex + 1) / widget.quiz.questions.length;
    final timerPct = _timeLeft / widget.quiz.timeLimitSeconds;
    final timerColor = timerPct > 0.5
        ? AppColors.success
        : timerPct > 0.25
            ? AppColors.warning
            : AppColors.error;

    return WillPopScope(
      onWillPop: () async {
        final exit = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
            title: Text(
              'Keluar Kuis?',
              style: GoogleFonts.cinzel(fontWeight: FontWeight.w700),
            ),
            content: Text(
              'Progres kuis akan hilang. Yakin ingin keluar?',
              style: GoogleFonts.lora(),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text('Lanjutkan', style: GoogleFonts.lora()),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error),
                child: Text('Keluar',
                    style: GoogleFonts.lora(color: Colors.white)),
              ),
            ],
          ),
        );
        return exit ?? false;
      },
      child: Scaffold(
        backgroundColor: AppColors.backgroundLight,
        appBar: AppBar(
          backgroundColor: AppColors.primaryDark,
          leading: IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () async {
              final exit = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  title: Text('Keluar Kuis?',
                      style: GoogleFonts.cinzel(fontWeight: FontWeight.w700)),
                  content: Text(
                    'Progres kuis akan hilang. Yakin ingin keluar?',
                    style: GoogleFonts.lora(),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text('Lanjutkan', style: GoogleFonts.lora()),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.error),
                      child: Text('Keluar',
                          style: GoogleFonts.lora(color: Colors.white)),
                    ),
                  ],
                ),
              );
              if (exit == true && mounted) Navigator.pop(context);
            },
          ),
          title: Text(
            widget.quiz.title,
            style: GoogleFonts.cinzel(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: timerColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: timerColor),
                ),
                child: Row(
                  children: [
                    Icon(Icons.timer_outlined, color: timerColor, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      _formatTime(_timeLeft),
                      style: GoogleFonts.cinzel(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: timerColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: AppColors.primaryDark,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${AppStrings.questionOf} ${_currentIndex + 1} ${AppStrings.of} ${widget.quiz.questions.length}',
                        style: GoogleFonts.lora(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                      Text(
                        'Skor: $_score',
                        style: GoogleFonts.cinzel(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.secondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: Colors.white24,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.secondary),
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColors.shadow,
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '${question.points} poin',
                                  style: GoogleFonts.lora(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            question.question,
                            style: GoogleFonts.lora(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(duration: 300.ms).slideY(begin: -0.05),
                    const SizedBox(height: 16),
                    ...question.options.asMap().entries.map(
                          (entry) => _buildOptionTile(
                              entry.key, entry.value, question),
                        ),
                    if (_isAnswered) ...[
                      const SizedBox(height: 16),
                      _buildExplanationCard(question),
                    ],
                  ],
                ),
              ),
            ),
            if (_isAnswered)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _nextQuestion,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      _currentIndex < widget.quiz.questions.length - 1
                          ? AppStrings.next
                          : AppStrings.finish,
                      style: GoogleFonts.cinzel(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.2),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile(int index, String text, QuizQuestion question) {
    final isCorrect = _isAnswered && index == question.correctIndex;
    final isWrong =
        _isAnswered && index == _selectedAnswer && !isCorrect;

    return GestureDetector(
      onTap: () => _selectAnswer(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _getOptionColor(index),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _getOptionBorderColor(index),
            width: isCorrect || isWrong ? 2 : 1,
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 4,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCorrect
                    ? AppColors.success
                    : isWrong
                        ? AppColors.error
                        : _selectedAnswer == index && !_isAnswered
                            ? AppColors.primary
                            : AppColors.backgroundCard,
              ),
              child: Center(
                child: isCorrect
                    ? const Icon(Icons.check_rounded,
                        color: Colors.white, size: 18)
                    : isWrong
                        ? const Icon(Icons.close_rounded,
                            color: Colors.white, size: 18)
                        : Text(
                            String.fromCharCode(65 + index),
                            style: GoogleFonts.cinzel(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: _selectedAnswer == index && !_isAnswered
                                  ? Colors.white
                                  : AppColors.textSecondary,
                            ),
                          ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.lora(
                  fontSize: 13,
                  color: AppColors.textPrimary,
                  height: 1.4,
                  fontWeight: isCorrect || isWrong
                      ? FontWeight.w600
                      : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (index * 60).ms).slideX(begin: 0.05);
  }

  Widget _buildExplanationCard(QuizQuestion question) {
    final isCorrect = _selectedAnswer == question.correctIndex;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCorrect
            ? AppColors.success.withOpacity(0.08)
            : AppColors.info.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCorrect
              ? AppColors.success.withOpacity(0.4)
              : AppColors.info.withOpacity(0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isCorrect ? Icons.check_circle_outline : Icons.info_outline,
                color: isCorrect ? AppColors.success : AppColors.info,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                isCorrect ? AppStrings.correct : AppStrings.incorrect,
                style: GoogleFonts.cinzel(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: isCorrect ? AppColors.success : AppColors.error,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            question.explanation,
            style: GoogleFonts.lora(
              fontSize: 12,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1);
  }
}