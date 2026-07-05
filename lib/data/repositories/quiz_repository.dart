import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:test_du_an_2/models/word_model.dart';
import 'package:test_du_an_2/models/topic_model.dart';
import 'package:test_du_an_2/data/mock_data.dart'; // Import file dữ liệu tĩnh mới

class QuizRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // 1. LẤY DANH SÁCH TOPIC
  Future<List<TopicModel>> getTopics() async {
    try {
      final snapshot = await _firestore.collection('topics').get();
      
      // Nếu Firebase trống, ta lấy dữ liệu từ file MockData
      if (snapshot.docs.isEmpty) return MockData.getTopics();
      
      return snapshot.docs.map((doc) => TopicModel.fromJson(doc.data() as Map<String, dynamic>)).toList();
    } catch (e) {
      // Nếu có lỗi (mất mạng...), cũng trả về dữ liệu tĩnh để app không crash
      return MockData.getTopics();
    }
  }

  // 2. LẤY TỪ VỰNG ĐỂ SINH CÂU HỎI
  Future<List<WordModel>> getWords({String? topicId}) async {
    try {
      Query query = _firestore.collection('words');
      if (topicId != null) {
        query = query.where('topicId', isEqualTo: topicId);
      }
      final snapshot = await query.get();
      
      // Nếu Firebase trống, lấy từ vựng mẫu từ MockData
      if (snapshot.docs.isEmpty) return MockData.getWords(topicId: topicId);
      
      return snapshot.docs.map((doc) => WordModel.fromJson(doc.data() as Map<String, dynamic>)).toList();
    } catch (e) {
      return MockData.getWords(topicId: topicId);
    }
  }
}
