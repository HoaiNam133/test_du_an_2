import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logging/logging.dart';
// <<< MỚI: Thêm các import cho Firebase và màn hình mới >>>
import 'package:firebase_core/firebase_core.dart';
import 'views/main_screen.dart';
// <<< HẾT PHẦN MỚI >>>
import 'views/pages/onboarding_screen.dart';
import 'res/app.context.extension.dart';

final Logger _appLogger = Logger('WordWiseApp');

// <<< MỚI: Cập nhật hàm main để khởi tạo Firebase >>>
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp();

  // 1. Cấu hình hệ thống logging
  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen((LogRecord record) {
    debugPrint(
      '${record.level.name}: [${record.time}] (${record.loggerName}): ${record.message}',
    );
  });

  _appLogger.info('Ứng dụng WordWise đang khởi chạy...');

  runApp(const ProviderScope(child: MyApp()));
}
// <<< HẾT PHẦN MỚI >>>

// Chuyển MyApp thành ConsumerWidget để lắng nghe hệ thống màu sắc từ Riverpod ngay từ root
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Lấy bảng màu hiện tại (Light/Dark Mode) từ Provider thông qua extension của bạn
    final colors = ref.colors;
    final isDark = colors.background.computeLuminance() < 0.5;

    return MaterialApp(
      title: 'WordWise',
      debugShowCheckedModeBanner:
      false, // Tắt banner DEBUG cho giao diện sạch đẹp
      // Khởi tạo ThemeData đồng bộ với Palette màu của app
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: colors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: colors.primary,
          brightness: isDark ? Brightness.dark : Brightness.light,
        ),
      ),

      // <<< MỚI: Thay đổi màn hình khởi đầu thành MainScreen để có BottomNav >>>
      home: const MainScreen(),
      // <<< HẾT PHẦN MỚI >>>
    );
  }
}
