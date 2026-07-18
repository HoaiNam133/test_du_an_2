import 'dart:math';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:test_du_an_2/data/repositories/quiz_repository.dart';
import 'package:test_du_an_2/models/quiz_question.dart';
import 'package:test_du_an_2/models/word_model.dart';

part 'quiz_play_viewmodel.g.dart';

@Riverpod(keepAlive: true) // Thêm dòng này để dữ liệu không bị tự động xóa
class QuizPlayViewModel extends _$QuizPlayViewModel {
  @override
  List<QuizQuestion> build() => [];

  // THUẬT TOÁN SINH CÂU HỎI TỰ ĐỘNG
  Future<void> generateQuiz({
    String? topicId, 
    required int questionCount,
  }) async {
    final repo = QuizRepository();
    
    // 1. Lấy toàn bộ từ vựng nguyên liệu (Pool of words)
    final allWords = await repo.getWords(topicId: topicId);
    
    if (allWords.length < 4) {
      throw Exception('Cần tối thiểu 4 từ để tạo bài kiểm tra');
    }

    // 2. Chọn ngẫu nhiên danh sách các từ sẽ làm "Câu hỏi" (Correct answers)
    final random = Random();
    List<WordModel> selectedWords = List.from(allWords);
    selectedWords.shuffle(random);
    
    // Giới hạn số lượng câu hỏi theo yêu cầu người dùng (hoặc lấy hết nếu là topic)
    final wordsToAsk = selectedWords.take(questionCount).toList();

    List<QuizQuestion> generatedQuestions = [];

    // 3. Với mỗi từ được chọn, tạo ra 3 đáp án sai (Distractors)
    for (var correctWord in wordsToAsk) {
      // Lấy tất cả các từ TRỪ từ hiện tại để làm đáp án sai
      List<WordModel> otherWords = allWords.where((w) => w.id != correctWord.id).toList();
      otherWords.shuffle(random);
      
      // Lấy 3 từ ngẫu nhiên làm đáp án sai
      List<String> distractors = otherWords.take(3).map((w) => w.meaning).toList();
      
      // Tạo danh sách 4 đáp án (1 đúng + 3 sai)
      List<String> options = [correctWord.meaning, ...distractors];
      options.shuffle(random); // Trộn vị trí các đáp án A, B, C, D

      // Tìm lại vị trí của đáp án đúng sau khi trộn
      int correctIndex = options.indexOf(correctWord.meaning);

      // Tạo đối tượng câu hỏi hoàn chỉnh
      generatedQuestions.add(QuizQuestion(
        id: correctWord.id,
        question: correctWord.word,
        phonetic: correctWord.phonetic,
        options: options,
        correctAnswerIndex: correctIndex,
      ));
    }

    state = generatedQuestions; // Cập nhật trạng thái để UI nhận được data
  }
}
