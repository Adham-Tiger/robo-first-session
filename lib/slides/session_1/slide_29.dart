import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide29Quiz extends StatefulWidget {
  const Slide29Quiz({super.key});

  @override
  State<Slide29Quiz> createState() => _Slide29QuizState();
}

class _Question {
  final String text;
  final List<String> options;
  final int correctIndex;
  _Question(this.text, this.options, this.correctIndex);
}

class _Slide29QuizState extends State<Slide29Quiz> {
  final List<_Question> _questions = [
    _Question(
      "1. What is the correct way to declare an integer variable in Dart?",
      ["integer x = 5;", "int x = 5;", "x = 5;", "int x = '5';"],
      1,
    ),
    _Question(
      "2. Which data type should be used to store a price like 49.99?",
      ["int", "String", "bool", "double"],
      3,
    ),
    _Question(
      "3. What character must end every programming statement in Dart?",
      [". (period)", "; (semicolon)", ": (colon)", ", (comma)"],
      1,
    ),
    _Question(
      "4. What is the entry point of a Dart program?",
      ["start()", "init()", "main()", "run()"],
      2,
    ),
    _Question(
      "5. How do you inject a variable's value into a string (String Interpolation)?",
      ["{name}", "\$name", "&name", "#name"],
      1,
    ),
    _Question(
      "6. What is the correct way to read string input from the console?",
      ["Console.read()", "input()", "stdin.readLineSync()", "Scanner.nextLine()"],
      2,
    ),
    _Question(
      "7. What does a ternary operator do?",
      ["Multiplies 3 numbers", "Shorthand for if-else", "Creates a loop", "Declares a class"],
      1,
    ),
    _Question(
      "8. Which loop is guaranteed to execute at least once?",
      ["for", "while", "do-while", "for-in"],
      2,
    ),
    _Question(
      "9. Which collection stores unordered, unique items?",
      ["List", "Array", "Map", "Set"],
      3,
    ),
    _Question(
      "10. Which keyword defines a variable whose value cannot change and is known at compile time?",
      ["final", "const", "static", "var"],
      1,
    ),
    _Question(
      "11. Which keyword is used to declare a variable that will be initialized later?",
      ["late", "delay", "lazy", "defer"],
      0,
    ),
    _Question(
      "12. How do you declare a variable that can safely hold a null value?",
      ["int null x;", "int x = null;", "int? x;", "Nullable<int> x;"],
      2,
    ),
    _Question(
      "13. Which OOP principle refers to bundling data and methods within a single class?",
      ["Inheritance", "Polymorphism", "Abstraction", "Encapsulation"],
      3,
    ),
    _Question(
      "14. What keyword is used to inherit from a parent class?",
      ["extends", "implements", "inherits", "super"],
      0,
    ),
    _Question(
      "15. In async programming, what keyword waits for a Future to complete?",
      ["wait", "yield", "await", "async"],
      2,
    ),
  ];

  int _currentQuestionIndex = 0;
  int? _selectedAnswer;
  bool _answered = false;
  int _score = 0;
  bool _quizFinished = false;

  void _submitAnswer(int index) {
    if (_answered) return;
    setState(() {
      _selectedAnswer = index;
      _answered = true;
      if (index == _questions[_currentQuestionIndex].correctIndex) {
        _score += 10;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
        _selectedAnswer = null;
        _answered = false;
      } else {
        _quizFinished = true;
      }
    });
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _selectedAnswer = null;
      _answered = false;
      _score = 0;
      _quizFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Interactive Basics Quiz",
      subtitle: "Check Your Knowledge",
      action: _quizFinished
          ? ElevatedButton.icon(
              onPressed: _resetQuiz,
              icon: Icon(Icons.refresh),
              label: Text(
                "Restart",
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.neonPurple,
              ),
            )
          : null,
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 650),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: AppTheme.cardBg.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 20,
              ),
            ],
          ),
          child: _quizFinished ? _buildQuizSummary() : _buildQuizQuestion(),
        ),
      ),
    );
  }

  Widget _buildQuizQuestion() {
    final q = _questions[_currentQuestionIndex];
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Progress indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "QUESTION ${_currentQuestionIndex + 1} OF ${_questions.length}",
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.neonCyan,
                  letterSpacing: 1,
                ),
              ),
              Text(
                "SCORE: $_score",
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.neonOrange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / _questions.length,
              color: AppTheme.neonCyan,
              backgroundColor: Colors.white12,
              minHeight: 4,
            ),
          ),
          const SizedBox(height: 24),

          // Question Text
          Text(
            q.text,
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 24),

          // Option buttons
          ...List.generate(q.options.length, (index) {
            Color borderCol = Colors.white12;
            Color bgCol = Colors.transparent;
            Widget? trailing;

            if (_answered) {
              if (index == q.correctIndex) {
                borderCol = AppTheme.neonGreen;
                bgCol = AppTheme.neonGreen.withValues(alpha: 0.15);
                trailing = Icon(Icons.check_circle, color: AppTheme.neonGreen);
              } else if (index == _selectedAnswer) {
                borderCol = Colors.redAccent;
                bgCol = Colors.redAccent.withValues(alpha: 0.15);
                trailing = Icon(Icons.cancel, color: Colors.redAccent);
              }
            } else {
              if (_selectedAnswer == index) {
                borderCol = AppTheme.neonCyan;
              }
            }

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: _answered ? null : () => _submitAnswer(index),
                borderRadius: BorderRadius.circular(12),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: bgCol,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: borderCol, width: 2),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        q.options[index],
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: _selectedAnswer == index
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      // ignore: use_null_aware_elements
                      if (trailing != null) trailing,
                    ],
                  ),
                ),
              ),
            );
          }),

          // Next button
          if (_answered) ...[
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: _nextQuestion,
                icon: Icon(Icons.navigate_next),
                label: Text(
                  _currentQuestionIndex < _questions.length - 1
                      ? "Next Question"
                      : "View Results",
                  style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.neonCyan,
                  foregroundColor: Colors.black,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildQuizSummary() {
    final pct = (_score / (_questions.length * 10)) * 100;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.emoji_events, size: 72, color: AppTheme.neonOrange),
        const SizedBox(height: 20),
        Text(
          "Quiz Completed!",
          style: GoogleFonts.outfit(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "You scored $_score out of ${_questions.length * 10} points (${pct.toInt()}%)",
          style: GoogleFonts.outfit(
            fontSize: 16,
            color: AppTheme.textSecondary,
          ),
        ),
        const SizedBox(height: 32),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            color: AppTheme.neonCyan.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.neonCyan),
          ),
          child: Text(
            pct >= 70
                ? "EXCELLENT WORK! YOU'RE A DART PRO! 🚀"
                : "GOOD TRY! RE-READ DART DATATYPES & RETRY!",
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: AppTheme.neonCyan,
            ),
          ),
        ),
      ],
    ).animate().scale(duration: 500.ms, curve: Curves.elasticOut);
  }
}
