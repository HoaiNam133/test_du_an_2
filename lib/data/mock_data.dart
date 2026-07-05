import 'package:test_du_an_2/models/topic_model.dart';
import 'package:test_du_an_2/models/word_model.dart';

/// Lớp chứa toàn bộ dữ liệu tĩnh (Fake Data) để test ứng dụng
class MockData {
  
  // Dữ liệu cho các Topic (Chủ đề)
  static List<TopicModel> getTopics() {
    return [
      TopicModel(id: 'travel_id', title: 'Travel', icon: 'flight', wordCount: 24),
      TopicModel(id: 'work_id', title: 'Work & Career', icon: 'work', wordCount: 18),
      TopicModel(id: 'food_id', title: 'Food & Drink', icon: 'restaurant', wordCount: 32),
    ];
  }

  // Dữ liệu cho các Từ vựng (Words)
  static List<WordModel> getWords({String? topicId}) {
    // Tạo 30 từ mẫu ngẫu nhiên để test thuật toán
    return List.generate(30, (index) => WordModel(
      id: '$index',
      word: 'Word $index',
      phonetic: '/word_$index/',
      meaning: 'Nghĩa của từ $index',
      topicId: topicId ?? 'general',
    ));
  }

  // Dữ liệu cho các lựa chọn phạm vi từ vựng (Scope Selector)
  static const List<Map<String, String>> quizScopeOptions = [
    {'title': 'Tất cả từ đã học', 'count': '120 từ', 'value': '120'},
    {'title': 'Từ đã học hôm nay', 'count': '20 từ', 'value': '20'},
    {'title': 'Từ đã học trong 7 ngày', 'count': '56 từ', 'value': '56'},
  ];

  // Dữ liệu cho các chủ đề (Topic Selector)
  static final List<Map<String, dynamic>> quizTopicOptions = [
    {'title': 'Travel', 'count': '24', 'icon': 'flight_takeoff'},
    {'title': 'Work & Career', 'count': '18', 'icon': 'work_outline'},
    {'title': 'Food & Drink', 'count': '32', 'icon': 'restaurant'},
    {'title': 'Education', 'count': '15', 'icon': 'school_outlined'},
    {'title': 'Health', 'count': '20', 'icon': 'favorite_border'},
    {'title': 'Technology', 'count': '12', 'icon': 'computer'},
  ];

  // Dữ liệu cho các lựa chọn trên màn hình chính (Dữ liệu tĩnh UI)
  static const List<Map<String, dynamic>> quizSelectorOptions = [
    {
      'id': '1',
      'title': 'Dựa trên các từ đã học',
      'desc': 'Tạo bài kiểm tra ngẫu nhiên từ những từ vựng bạn đã học.',
      'icon': 'menu_book_rounded',
    },
    {
      'id': '2',
      'title': 'Dựa trên topic đã học',
      'desc': 'Tạo bài kiểm tra ngẫu nhiên theo các chủ đề bạn đã học.',
      'icon': 'folder_rounded',
    },
  ];
}
