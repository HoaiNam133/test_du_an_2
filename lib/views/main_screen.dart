import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_du_an_2/views/pages/quiz_selector_screen.dart';
import 'package:test_du_an_2/res/app.context.extension.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  int _selectedIndex = 3; // Mặc định chọn tab "Kiểm tra" (index 3)

  // Danh sách các màn hình tương ứng với các tab
  final List<Widget> _screens = [
    const Center(child: Text('Home Screen')),
    const Center(child: Text('Quiz List Screen')),
    const Center(child: Text('History Screen')),
    const QuizSelectorScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final res = ref.res;

    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: res.colors.background,
        selectedItemColor: res.colors.primary,
        unselectedItemColor: res.colors.textSecondary,
        selectedLabelStyle: const TextStyle(fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt_rounded), label: 'Quiz List'),
          BottomNavigationBarItem(icon: Icon(Icons.history_rounded), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz_outlined), label: 'Kiểm tra'),
        ],
      ),
    );
  }
}
