import 'dart:async'; // <<< MỚI: Thư viện để dùng Timer
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_du_an_2/res/app.context.extension.dart';
import 'package:test_du_an_2/viewmodels/quiz_play_viewmodel.dart';
import 'quiz_result_screen.dart';

class QuizPlayingScreen extends ConsumerStatefulWidget {
  final int timeLimitMinutes; // <<< MỚI: Nhận thời gian từ màn hình trước

  const QuizPlayingScreen({super.key, required this.timeLimitMinutes});

  @override
  ConsumerState<QuizPlayingScreen> createState() => _QuizPlayingScreenState();
}

class _QuizPlayingScreenState extends ConsumerState<QuizPlayingScreen> {
  int _currentIndex = 0;
  int _selectedAnswerIndex = -1;
  bool _hasChecked = false;
  
  // Lưu lại danh sách các câu trả lời của người dùng
  final List<int> _userAnswers = [];

  // <<< MỚI: CÁC BIẾN CHO BỘ ĐẾM NGƯỢC >>>
  late Timer _timer;
  late int _secondsRemaining;

  @override
  void initState() {
    super.initState();
    // Chuyển số phút thành giây
    _secondsRemaining = widget.timeLimitMinutes * 60;
    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel(); // Quan trọng: Phải hủy timer khi thoát màn hình để tránh rò rỉ bộ nhớ
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        _timer.cancel();
        _handleTimeout(); // Xử lý khi hết thời gian
      }
    });
  }

  // Định dạng giây thành mm:ss
  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void _handleTimeout() {
    final questions = ref.read(quizPlayViewModelProvider);
    
    // 1. Lưu đáp án của câu hiện tại nếu người dùng đang chọn dở
    if (_userAnswers.length < questions.length) {
      _userAnswers.add(_selectedAnswerIndex);
    }
    
    // 2. Điền các câu chưa kịp làm bằng giá trị -1 (không trả lời)
    while (_userAnswers.length < questions.length) {
      _userAnswers.add(-1);
    }

    // 3. Thông báo và chuyển trang
    if (mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('Hết giờ!'),
          content: const Text('Thời gian làm bài đã kết thúc. Hãy xem kết quả của bạn.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Đóng dialog
                _navigateToResult();
              },
              child: const Text('Xem kết quả'),
            ),
          ],
        ),
      );
    }
  }

  void _navigateToResult() {
    final questions = ref.read(quizPlayViewModelProvider);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => QuizResultScreen(
          questions: questions,
          userAnswers: _userAnswers,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final res = ref.res;
    final questions = ref.watch(quizPlayViewModelProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (questions.isEmpty) {
      return const Scaffold(body: Center(child: Text('Dữ liệu đang được tải...')));
    }

    final currentQuestion = questions[_currentIndex];

    return Scaffold(
      backgroundColor: res.colors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: res.colors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Làm bài kiểm tra', style: res.typography.headingLarge.copyWith(fontSize: 20, color: res.colors.textPrimary)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(res.dimensions.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Câu ${_currentIndex + 1}/${questions.length}', 
                  style: TextStyle(color: res.colors.textSecondary, fontSize: 14)),
                Row(
                  children: [
                    Icon(Icons.access_time, color: _secondsRemaining < 30 ? Colors.red : res.colors.textSecondary, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      _formatTime(_secondsRemaining), // <<< ĐÃ SỬA: HIỂN THỊ GIỜ THẬT
                      style: TextStyle(
                        color: _secondsRemaining < 30 ? Colors.red : res.colors.textPrimary, 
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 40),
            
            Center(
              child: Column(
                children: [
                  Text(currentQuestion.question, 
                    style: res.typography.headingLarge.copyWith(fontSize: 36, color: res.colors.textPrimary)),
                  const SizedBox(height: 8),
                  Text(currentQuestion.phonetic, 
                    style: TextStyle(color: res.colors.textSecondary, fontSize: 18)),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.volume_up_rounded, color: Colors.blue, size: 32),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            
            Text('Chọn nghĩa đúng', style: TextStyle(color: res.colors.textSecondary, fontSize: 14)),
            const SizedBox(height: 16),
            
            Expanded(
              child: ListView.separated(
                itemCount: currentQuestion.options.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return _buildOptionItem(index, currentQuestion, isDark);
                },
              ),
            ),
            
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _selectedAnswerIndex == -1 ? null : _handleBottomButtonPress,
                style: ElevatedButton.styleFrom(
                  backgroundColor: res.colors.primary,
                  disabledBackgroundColor: Colors.grey.withOpacity(0.1),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text(
                  _hasChecked 
                    ? (_currentIndex < questions.length - 1 ? 'Câu tiếp theo' : 'Hoàn thành') 
                    : 'Kiểm tra', 
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _handleBottomButtonPress() {
    final questions = ref.read(quizPlayViewModelProvider);
    if (!_hasChecked) {
      setState(() {
        _hasChecked = true;
      });
    } else {
      // Lưu đáp án vừa chọn vào danh sách tổng hợp
      _userAnswers.add(_selectedAnswerIndex);

      if (_currentIndex < questions.length - 1) {
        setState(() {
          _currentIndex++;
          _selectedAnswerIndex = -1;
          _hasChecked = false;
        });
      } else {
        _timer.cancel(); // Dừng timer khi hoàn thành bài sớm
        _navigateToResult();
      }
    }
  }

  Widget _buildOptionItem(int index, dynamic question, bool isDark) {
    final res = ref.res;
    bool isSelected = _selectedAnswerIndex == index;
    bool isCorrect = question.correctAnswerIndex == index;
    
    Color boxColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    Color borderColor = Colors.white.withOpacity(0.05);
    Color textColor = res.colors.textPrimary;
    Widget? icon;

    if (_hasChecked) {
      if (isCorrect) {
        boxColor = Colors.green.withOpacity(0.1);
        borderColor = Colors.green;
        textColor = Colors.green;
        icon = const Icon(Icons.check_circle, color: Colors.green, size: 20);
      } else if (isSelected && !isCorrect) {
        boxColor = Colors.red.withOpacity(0.1);
        borderColor = Colors.red;
        textColor = Colors.red;
        icon = const Icon(Icons.cancel, color: Colors.red, size: 20);
      }
    } else if (isSelected) {
      boxColor = res.colors.primary.withOpacity(0.1);
      borderColor = res.colors.primary;
    }

    return GestureDetector(
      onTap: _hasChecked ? null : () => setState(() => _selectedAnswerIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          color: boxColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              question.options[index],
              style: TextStyle(color: textColor, fontSize: 16, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
            ),
            if (icon != null) icon,
          ],
        ),
      ),
    );
  }
}
