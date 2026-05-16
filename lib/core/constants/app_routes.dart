import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import '../../data/models/destination_model.dart';
import '../../data/models/quiz_model.dart';
import '/presentation/screens/auth/splash_screen.dart';
import '/presentation/screens/auth/login_screen.dart';
import '/presentation/screens/auth/register_screen.dart';
import '/presentation/screens/home/main_navigation_screen.dart';
import '/presentation/screens/destination/destination_detail_screen.dart';
import '/presentation/screens/quiz/quiz_play_screen.dart';
import '/presentation/screens/quiz/quiz_result_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String main = '/main';
  static const String destinationDetail = '/destinations/detail';
  static const String quizPlay = '/quiz/play';
  static const String quizResult = '/quiz/result';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return PageTransition(
          child: const SplashScreen(),
          type: PageTransitionType.fade,
          settings: settings,
        );
      case login:
        return PageTransition(
          child: const LoginScreen(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case register:
        return PageTransition(
          child: const RegisterScreen(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case main:
        return PageTransition(
          child: const MainNavigationScreen(),
          type: PageTransitionType.fade,
          settings: settings,
        );
      case destinationDetail:
        final destination = settings.arguments as DestinationModel;
        return PageTransition(
          child: DestinationDetailScreen(destination: destination),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case quizPlay:
        final quiz = settings.arguments as QuizModel;
        return PageTransition(
          child: QuizPlayScreen(quiz: quiz),
          type: PageTransitionType.scale,
          alignment: Alignment.center,
          settings: settings,
        );
      case quizResult:
        final args = settings.arguments as Map<String, dynamic>;
        return PageTransition(
          child: QuizResultScreen(
            score: args['score'],
            totalQuestions: args['totalQuestions'],
            quizTitle: args['quizTitle'],
            answers: args['answers'],
          ),
          type: PageTransitionType.scale,
          alignment: Alignment.center,
          settings: settings,
        );
      default:
        return PageTransition(
          child: const MainNavigationScreen(),
          type: PageTransitionType.fade,
          settings: settings,
        );
    }
  }
}