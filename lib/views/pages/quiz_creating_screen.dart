import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_du_an_2/res/app.context.extension.dart';
import 'package:test_du_an_2/viewmodels/quiz_play_viewmodel.dart';
import 'quiz_playing_screen.dart';

class QuizCreatingScreen extends ConsumerStatefulWidget {
  final String? topicId;
  final int questionCount;

  const QuizCreatingScreen({super.key, this.topicId, required this.questionCount});

  @override
  ConsumerState<QuizCreatingScreen> createState() => _QuizCreatingScreenState();
}

class _QuizCreatingScreenState extends ConsumerState<QuizCreatingScreen> {
  @override
  void initState() {
    super.initState();
    _startGenerating();
  }

  Future<void> _startGenerating() async {
    // Gọi thuật toán sinh câu hỏi
    await ref.read(quizPlayViewModelProvider.notifier).generateQuiz(
      topicId: widget.topicId,
      questionCount: widget.questionCount,
    );

    // Sau khi thuật toán chạy xong và có data, chuyển sang màn hình làm bài
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const QuizPlayingScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final res = ref.res;
    return Scaffold(
      backgroundColor: res.colors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Đang tạo bài kiểm tra', style: res.typography.headingLarge.copyWith(fontSize: 24, color: res.colors.textPrimary)),
            const SizedBox(height: 8),
            Text('Đang trộn câu hỏi ngẫu nhiên...', style: TextStyle(color: res.colors.textSecondary)),
            const SizedBox(height: 64),
            CircularProgressIndicator(color: res.colors.primary),
          ],
        ),
      ),
    );
  }
}
