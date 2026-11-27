import 'package:flutter/material.dart';
import 'package:w9_practice/ui/screens/questions/question_screen.dart';
import 'package:w9_practice/ui/screens/result/result_screen.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';

enum Screen { welcome, question, result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {

  int _questionIndex = 0;
  int _score = 0;
  Screen currentScreen = Screen.welcome;

  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      _questionIndex = 0;
      _score = 0;
      currentScreen = Screen.question;
    });
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    setState(() {
      if (answer == widget.quizService.quiz.questions[_questionIndex].goodAnswer) {
        _score++;
      }
      if (_questionIndex < widget.quizService.quiz.questions.length - 1) {
        _questionIndex++;
      } else {
        currentScreen = Screen.result;
      }
    });
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
    setState(() {
      currentScreen = Screen.welcome;
    });
  }

  Widget handleScreen() {
    switch (currentScreen) {
      case Screen.welcome:
        return WelcomeScreen(
          title: widget.quizService.quiz.title,
          onStartPresssed: onStartPressed,
        );
      case Screen.question:
        return QuestionScreen(question: widget.quizService.quiz.questions[_questionIndex],
          onAnswerSelected: onAnswerSelected,
        );
      case Screen.result:
        return ResultScreen(score: _score,
          onReStartPressed: onReStartPressed,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: handleScreen()
          ),
        ),
      );
  }
}
