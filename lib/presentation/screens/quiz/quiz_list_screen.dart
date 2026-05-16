import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/repositories/quiz_repository.dart';
import '../../../data/models/quiz_model.dart';

class QuizListScreen extends StatelessWidget {
  const QuizListScreen({super.key});

  Color _difficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Mudah':
        return AppColors.accent;
      case 'Menengah':
        return AppColors.warning;
      case 'Sulit':
        return AppColors.error;
      default:
        return AppColors.textHint;
    }
  }

  @override
  Widget build(BuildContext context) {
    final quizRepo = context.read<QuizRepository>();
    final quizzes = quizRepo.getAllQuizzes();
    final history = context.watch<QuizRepository>().scoreHistory;
    final bestScore = context.watch<QuizRepository>().bestScore;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 130,
            backgroundColor: AppColors.primaryDark,
            automaticallyImplyLeading: false,
            title: null,
            flexibleSpace: LayoutBuilder(
              builder: (context, constraints) {
                final isCollapsed = constraints.maxHeight <=
                    kToolbarHeight + MediaQuery.of(context).padding.top + 10;
                return FlexibleSpaceBar(
                  titlePadding: EdgeInsets.zero,
                  title: isCollapsed
                      ? Padding(
                          padding: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
                          child: Text(
                            AppStrings.quiz,
                            style: GoogleFonts.cinzel(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 1,
                            ),
                          ),
                        )
                      : null,
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF6B3A2A),
                          Color(0xFF8B2E0D),
                          Color(0xFFB5451B),
                        ],
                      ),
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              AppStrings.quizTitle,
                              style: GoogleFonts.cinzel(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              AppStrings.quizSubtitle,
                              style: GoogleFonts.lora(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.8),
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  collapseMode: CollapseMode.parallax,
                );
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (history.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  _buildScoreSummary(context, history.length, bestScore,
                      quizRepo.averageScore),
                ],
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Pilih Kategori Kuis',
                    style: GoogleFonts.cinzel(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ...quizzes.asMap().entries.map(
                      (entry) => Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                        child: _buildQuizCard(context, entry.value, entry.key),
                      ),
                    ),
                if (history.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      AppStrings.scoreHistory,
                      style: GoogleFonts.cinzel(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...history.take(5).map(
                        (result) => Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                          child: _buildHistoryItem(result),
                        ),
                      ),
                ],
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreSummary(
      BuildContext context, int total, int best, double avg) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildScoreStat('Total Kuis', total.toString(), Icons.quiz_outlined),
          ),
          Container(width: 1, height: 40, color: Colors.white24),
          Expanded(
            child: _buildScoreStat('Skor Terbaik', best.toString(), Icons.emoji_events_outlined),
          ),
          Container(width: 1, height: 40, color: Colors.white24),
          Expanded(
            child: _buildScoreStat('Rata-rata', avg.toStringAsFixed(0), Icons.analytics_outlined),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildScoreStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: AppColors.secondary, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.cinzel(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.lora(
            fontSize: 10,
            color: Colors.white.withOpacity(0.75),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildQuizCard(BuildContext context, QuizModel quiz, int index) {
    final diffColor = _difficultyColor(quiz.difficulty);
    final minutes = (quiz.timeLimitSeconds / 60).round();

    return GestureDetector(
      onTap: () =>
          Navigator.pushNamed(context, AppRoutes.quizPlay, arguments: quiz),
      child: Container(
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
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Container(
                width: 100,
                height: 110,
                color: AppColors.batikBrown.withOpacity(0.3),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      quiz.imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Center(
                        child: Icon(Icons.quiz_outlined,
                            color: AppColors.textLight, size: 36),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            AppColors.primaryDark.withOpacity(0.7),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 8,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: diffColor.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            quiz.difficulty,
                            style: GoogleFonts.lora(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quiz.title,
                      style: GoogleFonts.cinzel(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      quiz.description,
                      style: GoogleFonts.lora(
                        fontSize: 11,
                        color: AppColors.textHint,
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _buildQuizMeta(Icons.help_outline,
                            '${quiz.questionCount} soal'),
                        const SizedBox(width: 12),
                        _buildQuizMeta(
                            Icons.timer_outlined, '$minutes menit'),
                        const SizedBox(width: 12),
                        _buildQuizMeta(Icons.star_outline,
                            '${quiz.totalPoints} poin'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.primaryLight],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        AppStrings.startQuiz,
                        style: GoogleFonts.lora(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (index * 100).ms).slideY(begin: 0.1);
  }

  Widget _buildQuizMeta(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 12, color: AppColors.textHint),
        const SizedBox(width: 3),
        Text(
          text,
          style: GoogleFonts.lora(fontSize: 10, color: AppColors.textHint),
        ),
      ],
    );
  }

  Widget _buildHistoryItem(QuizResult result) {
    final pct = result.percentage;
    Color pctColor;
    if (pct >= 75) {
      pctColor = AppColors.success;
    } else if (pct >= 50) {
      pctColor = AppColors.warning;
    } else {
      pctColor = AppColors.error;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: pctColor.withOpacity(0.12),
            ),
            child: Center(
              child: Text(
                result.grade,
                style: GoogleFonts.cinzel(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: pctColor,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result.quizTitle,
                  style: GoogleFonts.lora(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  '${result.correctAnswers}/${result.totalQuestions} benar · ${result.completedAt.day}/${result.completedAt.month}/${result.completedAt.year}',
                  style: GoogleFonts.lora(
                      fontSize: 10, color: AppColors.textHint),
                ),
              ],
            ),
          ),
          Text(
            '${result.score}',
            style: GoogleFonts.cinzel(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: pctColor,
            ),
          ),
        ],
      ),
    );
  }
}