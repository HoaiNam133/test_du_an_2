import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_du_an_2/res/app.context.extension.dart';
import 'package:test_du_an_2/data/mock_data.dart';
import 'quiz_config_screen.dart';

class QuizTopicSelectorScreen extends ConsumerStatefulWidget {
  const QuizTopicSelectorScreen({super.key});

  @override
  ConsumerState<QuizTopicSelectorScreen> createState() => _QuizTopicSelectorScreenState();
}

class _QuizTopicSelectorScreenState extends ConsumerState<QuizTopicSelectorScreen> {
  String _selectedTopic = 'Travel';
  final List<Map<String, dynamic>> _topics = MockData.quizTopicOptions;

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'flight_takeoff': return Icons.flight_takeoff;
      case 'work_outline': return Icons.work_outline;
      case 'restaurant': return Icons.restaurant;
      case 'school_outlined': return Icons.school_outlined;
      case 'favorite_border': return Icons.favorite_border;
      case 'computer': return Icons.computer;
      default: return Icons.help_outline;
    }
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
            Text('Chọn topic', style: res.typography.headingLarge.copyWith(fontSize: 24, color: res.colors.textPrimary)),
            const SizedBox(height: 8),
            Text('Bạn muốn ôn tập chủ đề nào?', style: res.typography.bodyFeature.copyWith(color: res.colors.textSecondary)),
            const SizedBox(height: 32),
            Expanded(
              child: ListView.separated(
                itemCount: _topics.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final topic = _topics[index];
                  bool isSelected = _selectedTopic == topic['title'];

                  return GestureDetector(
                    onTap: () => setState(() => _selectedTopic = topic['title']!),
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
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05), borderRadius: BorderRadius.circular(8)),
                            child: Icon(_getIcon(topic['icon']), color: res.colors.textPrimary, size: 20),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(topic['title']!, style: res.typography.headingLarge.copyWith(fontSize: 16, color: res.colors.textPrimary)),
                                Text('${topic['count']} từ', style: res.typography.bodyFeature.copyWith(fontSize: 12, color: res.colors.textSecondary)),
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
                  final selectedData = _topics.firstWhere((e) => e['title'] == _selectedTopic);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuizConfigScreen(
                        configType: 'topic', 
                        totalWords: int.parse(selectedData['count']!),
                        title: _selectedTopic,
                        topicId: selectedData['id'], // Truyền ID thật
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
