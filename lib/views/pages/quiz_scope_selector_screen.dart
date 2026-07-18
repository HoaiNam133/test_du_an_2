import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_du_an_2/res/app.context.extension.dart';
import 'package:test_du_an_2/data/mock_data.dart';
import 'quiz_config_screen.dart';

class QuizScopeSelectorScreen extends ConsumerStatefulWidget {
  const QuizScopeSelectorScreen({super.key});

  @override
  ConsumerState<QuizScopeSelectorScreen> createState() => _QuizScopeSelectorScreenState();
}

class _QuizScopeSelectorScreenState extends ConsumerState<QuizScopeSelectorScreen> {
  String _selectedScope = 'Tất cả từ đã học';
  final List<Map<String, String>> _scopes = MockData.quizScopeOptions;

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
            Text('Chọn phạm vi từ vựng', style: res.typography.headingLarge.copyWith(fontSize: 24, color: res.colors.textPrimary)),
            const SizedBox(height: 8),
            Text('Bạn muốn ôn tập từ vựng nào?', style: res.typography.bodyFeature.copyWith(color: res.colors.textSecondary)),
            const SizedBox(height: 32),
            Expanded(
              child: ListView.separated(
                itemCount: _scopes.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final scope = _scopes[index];
                  bool isSelected = _selectedScope == scope['title'];

                  return GestureDetector(
                    onTap: () => setState(() => _selectedScope = scope['title']!),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected ? res.colors.primary.withOpacity(0.1) : (isDark ? const Color(0xFF1E293B) : Colors.white),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: isSelected ? res.colors.primary : (isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05))),
                        boxShadow: isSelected || isDark ? [] : [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
                      ),
                      child: Row(
                        children: [
                          Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_off, color: isSelected ? res.colors.primary : Colors.grey),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(scope['title']!, style: res.typography.headingLarge.copyWith(fontSize: 16, color: res.colors.textPrimary)),
                                Text(scope['count']!, style: res.typography.bodyFeature.copyWith(fontSize: 12, color: res.colors.textSecondary)),
                              ],
                            ),
                          ),
                        ],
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
                onPressed: () {
                  // Lấy số lượng từ tương ứng với scope đã chọn
                  final selectedData = _scopes.firstWhere((e) => e['title'] == _selectedScope);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuizConfigScreen(
                        configType: 'scope', 
                        totalWords: int.parse(selectedData['value']!),
                        title: _selectedScope,
                        topicId: null, // Scope thì không lọc theo topicId
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: res.colors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Tiếp tục', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
