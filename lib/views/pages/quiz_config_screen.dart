import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_du_an_2/res/app.context.extension.dart';
import 'quiz_creating_screen.dart';

class QuizConfigScreen extends ConsumerStatefulWidget {
  final String configType; // 'scope' hoặc 'topic'
  final int totalWords;    // Tổng số từ khả dụng
  final String title;      // Tiêu đề của mục đã chọn
  final String? topicId;   // Thêm topicId vào đây

  const QuizConfigScreen({
    super.key, 
    required this.configType, 
    required this.totalWords,
    required this.title,
    this.topicId,
  });

  @override
  ConsumerState<QuizConfigScreen> createState() => _QuizConfigScreenState();
}

class _QuizConfigScreenState extends ConsumerState<QuizConfigScreen> {
  bool _includeMemorized = true;
  double _timeLimit = 15.0; // Mặc định 15 phút
  late String _questionCount;
  final TextEditingController _customCountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Nếu là topic, mặc định chọn tất cả từ. Nếu là scope, mặc định 20 câu.
    _questionCount = widget.configType == 'topic' ? widget.totalWords.toString() : '20';
  }

  @override
  Widget build(BuildContext context) {
    final res = ref.res;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: res.colors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: res.colors.textPrimary),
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
            Text('Cài đặt bài kiểm tra', style: res.typography.headingLarge.copyWith(fontSize: 24, color: res.colors.textPrimary)),
            const SizedBox(height: 8),
            Text('Thiết lập bài kiểm tra cho: ${widget.title}', style: res.typography.bodyFeature.copyWith(color: res.colors.textSecondary)),
            const SizedBox(height: 32),
            
            // 1. CHỌN SỐ LƯỢNG CÂU HỎI
            Text('Số lượng câu hỏi', style: TextStyle(color: res.colors.textPrimary, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            if (widget.configType == 'scope') ...[
              // Hiển thị lựa chọn 10-20-30 cho Scope
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: ['10', '20', '30'].map((count) {
                  bool isSelected = _questionCount == count;
                  return _buildChoiceChip(count, isSelected, () => setState(() => _questionCount = count));
                }).toList(),
              ),
              const SizedBox(height: 12),
              // Ô nhập số lượng tự chọn
              TextField(
                controller: _customCountController,
                keyboardType: TextInputType.number,
                style: TextStyle(color: res.colors.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Nhập số câu (tối đa ${widget.totalWords})',
                  hintStyle: TextStyle(color: res.colors.textSecondary, fontSize: 14),
                  filled: true,
                  fillColor: isDark ? const Color(0xFF1E293B) : Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
                onChanged: (val) => setState(() => _questionCount = val),
              ),
            ] else ...[
              // Topic: Số lượng cố định
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1E293B) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('${widget.totalWords} câu (Tất cả từ trong topic)', style: TextStyle(color: res.colors.textPrimary)),
              ),
            ],

            const SizedBox(height: 24),

            // 2. CHỌN THỜI GIAN (SLIDER)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Thời gian làm bài', style: TextStyle(color: res.colors.textPrimary, fontWeight: FontWeight.bold)),
                Text('${_timeLimit.toInt()} phút', style: TextStyle(color: res.colors.primary, fontWeight: FontWeight.bold)),
              ],
            ),
            Slider(
              value: _timeLimit,
              min: 1.0,
              max: 20.0,
              divisions: 19,
              activeColor: res.colors.primary,
              onChanged: (val) => setState(() => _timeLimit = val),
            ),

            const SizedBox(height: 24),
            
            // 3. BAO GỒM TỪ ĐÃ NHỚ
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Bao gồm từ đã nhớ', style: res.typography.bodyFeature.copyWith(color: res.colors.textPrimary)),
                Switch(
                  value: _includeMemorized,
                  onChanged: (value) => setState(() => _includeMemorized = value),
                  activeColor: res.colors.primary,
                ),
              ],
            ),
            
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(
                      builder: (context) => QuizCreatingScreen(
                        topicId: widget.topicId, 
                        questionCount: int.tryParse(_questionCount) ?? 20,
                        timeLimitMinutes: _timeLimit.toInt(), // Truyền số phút sang màn hình tiếp theo
                      )
                    )
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: res.colors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Bắt đầu kiểm tra', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildChoiceChip(String label, bool isSelected, VoidCallback onTap) {
    final res = ref.res;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        padding: const EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? res.colors.primary : (Theme.of(context).brightness == Brightness.dark ? const Color(0xFF1E293B) : Colors.white),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? res.colors.primary : Colors.grey.withOpacity(0.2)),
        ),
        child: Text('$label câu', style: TextStyle(color: isSelected ? Colors.white : res.colors.textPrimary, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
