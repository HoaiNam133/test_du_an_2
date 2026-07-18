import 'package:test_du_an_2/models/word_model.dart';
import 'package:test_du_an_2/models/topic_model.dart';
import 'package:test_du_an_2/data/mock_data.dart';

class QuizRepository {
  // 1. LẤY DANH SÁCH TOPIC
  Future<List<TopicModel>> getTopics() async {
    // Trả về dữ liệu tĩnh ngay lập tức
    return MockData.getTopics();
  }

  // 2. LẤY TỪ VỰNG ĐỂ SINH CÂU HỎI
  Future<List<WordModel>> getWords({String? topicId}) async {
    // Trả về dữ liệu tĩnh ngay lập tức
    return MockData.getWords(topicId: topicId);
  }
}
