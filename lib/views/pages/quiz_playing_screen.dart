import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_du_an_2/res/app.context.extension.dart';
import 'package:test_du_an_2/viewmodels/quiz_play_viewmodel.dart';

class QuizPlayingScreen extends ConsumerStatefulWidget {
  const QuizPlayingScreen({super.key});

  @override
  ConsumerState<QuizPlayingScreen> createState() => _QuizPlayingScreenState();
}

class _QuizPlayingScreenState extends ConsumerState<QuizPlayingScreen> {
  int _currentIndex = 0; // Câu hỏi hiện tại
  int _selectedAnswerIndex = -1;

  @override
  Widget build(BuildContext context) {
    final res = ref.res;
    // Lấy danh sách câu hỏi đã được trộn từ ViewModel
    final questions = ref.watch(quizPlayViewModelProvider);

    if (questions.isEmpty) {
      return const Scaffold(body: Center(child: Text('Không có dữ liệu câu hỏi')));
    }

    final currentQuestion = questions[_currentIndex];

    return Scaffold(
      backgroundColor: res.colors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.close, color: res.colors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(res.dimensions.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Câu ${_currentIndex + 1}/${questions.length}', 
              style: TextStyle(color: res.colors.textSecondary, fontSize: 14)),
            const SizedBox(height: 32),
            
            // Câu hỏi
            Center(
              child: Column(
                children: [
                  Text(currentQuestion.question, style: res.typography.headingLarge.copyWith(fontSize: 32, color: res.colors.textPrimary)),
                  const SizedBox(height: 8),
                  Text(currentQuestion.phonetic, style: TextStyle(color: res.colors.textSecondary, fontSize: 18)),
                ],
              ),
            ),
            const SizedBox(height: 48),
            
            // Danh sách đáp án (Đã được trộn ngẫu nhiên bởi thuật toán)
            Expanded(
              child: ListView.separated(
                itemCount: currentQuestion.options.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  bool isSelected = _selectedAnswerIndex == index;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedAnswerIndex = index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                      decoration: BoxDecoration(
                        color: isSelected ? res.colors.primary.withOpacity(0.1) : (Theme.of(context).brightness == Brightness.dark ? const Color(0xFF1E293B) : Colors.white),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: isSelected ? res.colors.primary : Colors.grey.withOpacity(0.1)),
                      ),
                      child: Text(
                        currentQuestion.options[index],
                        style: TextStyle(color: isSelected ? res.colors.primary : res.colors.textPrimary, fontSize: 16),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _selectedAnswerIndex == -1 ? null : () {
                  if (_currentIndex < questions.length - 1) {
                    setState(() {
                      _currentIndex++;
                      _selectedAnswerIndex = -1;
                    });
                  } else {
                    // Xử lý khi hoàn thành bài test
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: res.colors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(_currentIndex < questions.length - 1 ? 'Câu tiếp theo' : 'Hoàn thành', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
