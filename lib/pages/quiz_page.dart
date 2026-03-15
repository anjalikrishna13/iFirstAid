import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/quiz_data.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _showExplanation = false;
  int? _selectedOptionIndex;
  late List<QuizQuestion> _questions;

  @override
  void initState() {
    super.initState();
    _questions = getRandomQuestions(count: 5);
  }

  void _onOptionSelected(int index) {
    if (_showExplanation) return; // Prevent clicking again

    setState(() {
      _selectedOptionIndex = index;
      _showExplanation = true;
      if (index == _questions[_currentQuestionIndex].correctOptionIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _showExplanation = false;
        _selectedOptionIndex = null;
      });
    } else {
      // Quiz finished
      setState(() {
        _currentQuestionIndex++; // Move past the last question to show results
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      _questions = getRandomQuestions(count: 5);
      _currentQuestionIndex = 0;
      _score = 0;
      _showExplanation = false;
      _selectedOptionIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "First Aid Quiz",
          style: GoogleFonts.poppins(
            color: isDarkMode ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.black87,
        ),
      ),
      body: _currentQuestionIndex >= _questions.length
          ? _buildResultsView(isDarkMode)
          : _buildQuestionView(isDarkMode),
    );
  }

  Widget _buildQuestionView(bool isDarkMode) {
    final question = _questions[_currentQuestionIndex];
    
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Progress Indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Question ${_currentQuestionIndex + 1} of ${_questions.length}",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isDarkMode ? Colors.white54 : Colors.black54,
                ),
              ),
              Text(
                "Score: $_score",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: (_currentQuestionIndex + 1) / _questions.length,
            backgroundColor: isDarkMode ? Colors.white10 : Colors.black12,
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(8),
            minHeight: 8,
          ),
          const SizedBox(height: 40),

          // Question Text
          Text(
            question.questionText,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: isDarkMode ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 40),

          // Options
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: question.options.length,
              itemBuilder: (context, index) {
                return _buildOptionButton(index, question.options[index], question.correctOptionIndex, isDarkMode);
              },
            ),
          ),

          // Explanation Box and Next Button
          if (_showExplanation) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _selectedOptionIndex == question.correctOptionIndex 
                    ? Colors.green.withOpacity(0.1) 
                    : Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _selectedOptionIndex == question.correctOptionIndex 
                      ? Colors.green 
                      : Colors.red,
                  width: 1,
                )
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        _selectedOptionIndex == question.correctOptionIndex ? Icons.check_circle : Icons.cancel,
                        color: _selectedOptionIndex == question.correctOptionIndex ? Colors.green : Colors.red,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _selectedOptionIndex == question.correctOptionIndex ? "Correct!" : "Incorrect!",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          color: _selectedOptionIndex == question.correctOptionIndex ? Colors.green : Colors.red,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    question.explanation,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: isDarkMode ? Colors.white70 : Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: _nextQuestion,
              child: Text(
                _currentQuestionIndex == _questions.length - 1 ? "Finish Quiz" : "Next Question",
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }

  Widget _buildOptionButton(int index, String text, int correctIndex, bool isDarkMode) {
    Color getButtonColor() {
      if (!_showExplanation) {
        return isDarkMode ? const Color(0xFF1E293B) : Colors.white;
      }
      if (index == correctIndex) {
        return Colors.green;
      }
      if (index == _selectedOptionIndex && index != correctIndex) {
        return Colors.red;
      }
      return isDarkMode ? const Color(0xFF1E293B) : Colors.white;
    }

    Color getTextColor() {
      if (!_showExplanation) {
        return isDarkMode ? Colors.white : Colors.black87;
      }
      if (index == correctIndex || (index == _selectedOptionIndex && index != correctIndex)) {
        return Colors.white;
      }
      return isDarkMode ? Colors.white : Colors.black87;
    }

    Color getBorderColor() {
       if (!_showExplanation) {
         return isDarkMode ? Colors.white10 : Colors.black12;
       }
       if (index == correctIndex) return Colors.green;
       if (index == _selectedOptionIndex && index != correctIndex) return Colors.red;
       return isDarkMode ? Colors.white10 : Colors.black12;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: InkWell(
        onTap: () => _onOptionSelected(index),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: getButtonColor(),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: getBorderColor(), width: 2),
            boxShadow: [
              if (!_showExplanation)
                BoxShadow(
                  color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: getTextColor().withOpacity(0.5),
                  ),
                ),
                child: Text(
                  String.fromCharCode(65 + index), // A, B, C, D
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: getTextColor(),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  text,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: getTextColor(),
                  ),
                ),
              ),
              if (_showExplanation && index == correctIndex)
                const Icon(Icons.check_circle, color: Colors.white),
              if (_showExplanation && index == _selectedOptionIndex && index != correctIndex)
                const Icon(Icons.cancel, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultsView(bool isDarkMode) {
    double percentage = _score / _questions.length;
    String message = "Good Job!";
    if (percentage == 1.0) message = "Perfect Score!";
    else if (percentage < 0.5) message = "Keep Learning!";

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              percentage >= 0.8 ? Icons.emoji_events : Icons.school,
              size: 100,
              color: Colors.amber,
            ),
            const SizedBox(height: 24),
            Text(
              message,
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "You scored $_score out of ${_questions.length}",
              style: GoogleFonts.poppins(
                fontSize: 20,
                color: isDarkMode ? Colors.white70 : Colors.black54,
              ),
            ),
            const SizedBox(height: 48),
            // Restart
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _restartQuiz,
                child: Text("Retake Quiz", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
            // Home
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: BorderSide(color: Theme.of(context).colorScheme.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Back to Home", 
                  style: GoogleFonts.poppins(
                    fontSize: 16, 
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  )
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
