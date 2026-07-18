import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_du_an_2/res/app.context.extension.dart';
import 'package:test_du_an_2/viewmodels/quiz_play_viewmodel.dart';
import 'quiz_playing_screen.dart';

class QuizCreatingScreen extends ConsumerStatefulWidget {
  final String? topicId;
  final int questionCount;
  final int timeLimitMinutes; // Thêm biến thời gian

  const QuizCreatingScreen({
    super.key, 
    this.topicId, 
    required this.questionCount,
    required this.timeLimitMinutes,
  });

  @override
  ConsumerState<QuizCreatingScreen> createState() => _QuizCreatingScreenState();
}

class _QuizCreatingScreenState extends ConsumerState<QuizCreatingScreen> {
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _startGenerating();
  }

  Future<void> _startGenerating() async {
    try {
      final startTime = DateTime.now();

      // 1. Chạy thuật toán lấy dữ liệu
      await ref.read(quizPlayViewModelProvider.notifier).generateQuiz(
        topicId: widget.topicId,
        questionCount: widget.questionCount,
      );

      final elapsedTime = DateTime.now().difference(startTime).inMilliseconds;

      // Đợi ít nhất 800ms để hiệu ứng mượt mà
      if (elapsedTime < 800) {
        await Future.delayed(Duration(milliseconds: 800 - elapsedTime));
      }

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => QuizPlayingScreen(
              timeLimitMinutes: widget.timeLimitMinutes, // Truyền tiếp thời gian sang trang chơi
            ),
          ),
        );
      }
    } catch (e) {
      // Nếu có lỗi, hiển thị lên màn hình thay vì bị treo
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final res = ref.res;
    
    // THEO DÕI ĐỂ GIỮ CHO PROVIDER KHÔNG BỊ DISPOSE (XÓA) KHI ĐANG CHẠY
    ref.watch(quizPlayViewModelProvider);
    
    if (_errorMessage != null) {
      return Scaffold(
        backgroundColor: res.colors.background,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 60),
                const SizedBox(height: 16),
                Text('Lỗi khi tạo bài tập:', style: res.typography.headingLarge.copyWith(fontSize: 18, color: Colors.red)),
                const SizedBox(height: 8),
                Text(_errorMessage!, textAlign: TextAlign.center, style: TextStyle(color: res.colors.textSecondary)),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Quay lại'),
                ),
              ],
            ),
          ),
        ),
      );
    }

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
