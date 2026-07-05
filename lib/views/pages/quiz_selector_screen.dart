// <<< ĐÃ SỬA: MÀN HÌNH TĨNH HOÀN TOÀN, KHÔNG PHỤ THUỘC VIEWMODEL/REPOSITORY >>>

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_du_an_2/res/app.context.extension.dart';
import 'quiz_scope_selector_screen.dart';
import 'quiz_topic_selector_screen.dart';

import 'package:test_du_an_2/data/mock_data.dart'; // Import MockData

class QuizSelectorScreen extends ConsumerWidget {
  const QuizSelectorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final res = ref.res;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Lấy danh sách các tùy chọn từ MockData
    final options = MockData.quizSelectorOptions;

    return Scaffold(
      backgroundColor: res.colors.background,
      appBar: AppBar(
        title: Text(
          'Kiểm tra',
          style: res.typography.headingLarge.copyWith(
            fontSize: 24,
            color: res.colors.textPrimary,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: res.dimensions.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              'Tạo bài kiểm tra ngẫu nhiên',
              style: res.typography.bodyFeature.copyWith(color: res.colors.textSecondary),
            ),
            const SizedBox(height: 32),
            
            Text(
              'Chọn cách tạo bài kiểm tra',
              style: res.typography.headingLarge.copyWith(
                fontSize: 18,
                color: res.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),

            // Dùng vòng lặp để vẽ các Card từ dữ liệu tĩnh trong MockData
            ...options.map((opt) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _buildOptionCard(
                context,
                res,
                isDark,
                title: opt['title'],
                description: opt['desc'],
                icon: opt['icon'] == 'menu_book_rounded' ? Icons.menu_book_rounded : Icons.folder_rounded,
                onTap: () {
                  if (opt['id'] == '1') {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const QuizScopeSelectorScreen()));
                  } else {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const QuizTopicSelectorScreen()));
                  }
                },
              ),
            )),

            const Spacer(),
            _buildHintBox(res),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // Widget vẽ Card lựa chọn (Tĩnh)
  Widget _buildOptionCard(
    BuildContext context,
    dynamic res,
    bool isDark, {
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
          ),
          boxShadow: isDark
              ? []
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: res.colors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: res.colors.primary, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: res.typography.headingLarge.copyWith(
                      fontSize: 16,
                      color: res.colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: res.typography.bodyFeature.copyWith(
                      fontSize: 13,
                      color: res.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: res.colors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHintBox(dynamic res) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.lightbulb_outline_rounded, color: Colors.amber, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mẹo nhỏ',
                  style: res.typography.headingLarge.copyWith(
                    fontSize: 14,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Làm kiểm tra giúp bạn ghi nhớ lâu hơn 70% so với chỉ đọc lại từ vựng.',
                  style: res.typography.bodyFeature.copyWith(
                    fontSize: 12,
                    color: Colors.amber.withOpacity(0.8),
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
