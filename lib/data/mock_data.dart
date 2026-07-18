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
    // Danh sách 10 từ vựng thực tế để test bài kiểm tra
    final realWords = [
      WordModel(id: 'w1', word: 'Abandon', phonetic: '/əˈbændən/', meaning: 'Từ bỏ', topicId: 'travel_id'),
      WordModel(id: 'w2', word: 'Absolute', phonetic: '/ˈæbsəluːt/', meaning: 'Tuyệt đối', topicId: 'travel_id'),
      WordModel(id: 'w3', word: 'Academic', phonetic: '/ˌækəˈdemɪk/', meaning: 'Học thuật', topicId: 'education_id'),
      WordModel(id: 'w4', word: 'Accurate', phonetic: '/ˈækjərət/', meaning: 'Chính xác', topicId: 'work_id'),
      WordModel(id: 'w5', word: 'Achieve', phonetic: '/əˈtʃiːv/', meaning: 'Đạt được', topicId: 'work_id'),
      WordModel(id: 'w6', word: 'Acknowledge', phonetic: '/əkˈnɒlɪdʒ/', meaning: 'Công nhận', topicId: 'general'),
      WordModel(id: 'w7', word: 'Acquire', phonetic: '/əˈkwaɪə(r)/', meaning: 'Giành được', topicId: 'general'),
      WordModel(id: 'w8', word: 'Adapt', phonetic: '/əˈdæpt/', meaning: 'Thích nghi', topicId: 'travel_id'),
      WordModel(id: 'w9', word: 'Adequate', phonetic: '/ˈædɪkwət/', meaning: 'Đầy đủ', topicId: 'general'),
      WordModel(id: 'w10', word: 'Adjust', phonetic: '/əˈdʒʌst/', meaning: 'Điều chỉnh', topicId: 'general'),
    ];

    if (topicId != null) {
      final filtered = realWords.where((w) => w.topicId == topicId).toList();
      // Nếu lọc xong mà ít hơn 4 từ, ta lấy thêm các từ khác cho đủ 4 để thuật toán trộn không lỗi
      if (filtered.length < 4) {
        filtered.addAll(realWords.where((w) => w.topicId != topicId).take(4 - filtered.length));
      }
      return filtered;
    }
    
    return realWords;
  }

  // Dữ liệu cho các lựa chọn phạm vi từ vựng (Scope Selector)
  static const List<Map<String, String>> quizScopeOptions = [
    {'id': 'all', 'title': 'Tất cả từ đã học', 'count': '120 từ', 'value': '120'},
    {'id': 'today', 'title': 'Từ đã học hôm nay', 'count': '20 từ', 'value': '20'},
    {'id': '7days', 'title': 'Từ đã học trong 7 ngày', 'count': '56 từ', 'value': '56'},
  ];

  // Dữ liệu cho các chủ đề (Topic Selector)
  static final List<Map<String, dynamic>> quizTopicOptions = [
    {'id': 'travel_id', 'title': 'Travel', 'count': '24', 'icon': 'flight_takeoff'},
    {'id': 'work_id', 'title': 'Work & Career', 'count': '18', 'icon': 'work_outline'},
    {'id': 'food_id', 'title': 'Food & Drink', 'count': '32', 'icon': 'restaurant'},
    {'id': 'education_id', 'title': 'Education', 'count': '15', 'icon': 'school_outlined'},
    {'id': 'health_id', 'title': 'Health', 'count': '20', 'icon': 'favorite_border'},
    {'id': 'tech_id', 'title': 'Technology', 'count': '12', 'icon': 'computer'},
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
