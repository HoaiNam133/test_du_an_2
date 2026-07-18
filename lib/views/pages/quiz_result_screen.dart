import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_du_an_2/res/app.context.extension.dart';
import 'package:test_du_an_2/models/quiz_question.dart';

class QuizResultScreen extends ConsumerWidget {
  final List<QuizQuestion> questions;
  final List<int> userAnswers; // Danh sách các index mà người dùng đã chọn

  const QuizResultScreen({
    super.key,
    required this.questions,
    required this.userAnswers,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final res = ref.res;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Tính toán số câu đúng
    int correctCount = 0;
    for (int i = 0; i < questions.length; i++) {
      if (userAnswers[i] == questions[i].correctAnswerIndex) {
        correctCount++;
      }
    }

    return Scaffold(
      backgroundColor: res.colors.background,
      appBar: AppBar(
        title: Text('Kết quả bài tập', style: res.typography.headingLarge.copyWith(fontSize: 20, color: res.colors.textPrimary)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          const SizedBox(height: 24),
          // Phần tóm tắt điểm số
          Center(
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 120,
                      height: 120,
                      child: CircularProgressIndicator(
                        value: correctCount / questions.length,
                        strokeWidth: 10,
                        backgroundColor: Colors.grey.withOpacity(0.1),
                        valueColor: AlwaysStoppedAnimation<Color>(res.colors.primary),
                      ),
                    ),
                    Text(
                      '${((correctCount / questions.length) * 100).toInt()}%',
                      style: res.typography.headingLarge.copyWith(fontSize: 28, color: res.colors.textPrimary),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Bạn đã đúng $correctCount/${questions.length} câu',
                  style: TextStyle(color: res.colors.textSecondary, fontSize: 16),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          
          // Danh sách chi tiết câu đúng/sai
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: res.dimensions.screenPadding),
              itemCount: questions.length,
              itemBuilder: (context, index) {
                final q = questions[index];
                final isCorrect = userAnswers[index] == q.correctAnswerIndex;
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E293B) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: isCorrect ? Colors.green.withOpacity(0.3) : Colors.red.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isCorrect ? Icons.check_circle : Icons.cancel,
                        color: isCorrect ? Colors.green : Colors.red,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(q.question, style: TextStyle(color: res.colors.textPrimary, fontWeight: FontWeight.bold, fontSize: 16)),
                            Text(
                              isCorrect ? 'Đáp án: ${q.options[q.correctAnswerIndex]}' : 'Bạn chọn: ${userAnswers[index] == -1 ? "Bỏ qua" : q.options[userAnswers[index]]}',
                              style: TextStyle(color: res.colors.textSecondary, fontSize: 14),
                            ),
                            if (!isCorrect)
                              Text(
                                'Đúng là: ${q.options[q.correctAnswerIndex]}',
                                style: const TextStyle(color: Colors.green, fontSize: 14),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          
          // 2 nút bấm ở dưới
          Padding(
            padding: EdgeInsets.all(res.dimensions.screenPadding),
            child: Row(
              children: [
                // Nút Quay lại màn hình chọn
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: BorderSide(color: res.colors.primary),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text('Trang kiểm tra', style: TextStyle(color: res.colors.primary, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 16),
                // Nút Làm lại
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(), // Quay lại trang Playing
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: res.colors.primary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Làm lại', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
