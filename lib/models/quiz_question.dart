// <<< MỚI: MODEL ĐỊNH NGHĨA CẤU TRÚC MỘT CÂU HỎI TRONG BÀI KIỂM TRA >>>

class QuizQuestion {
  final String id;
  final String question; // Từ vựng cần hỏi (VD: abandon)
  final String phonetic; // Phiên âm (VD: /əˈbændən/)
  final List<String> options; // Danh sách các đáp án A, B, C, D
  final int correctAnswerIndex; // Vị trí đáp án đúng (0, 1, 2, 3)
  final String? audioPath; // Đường dẫn file âm thanh (nếu có)

  QuizQuestion({
    required this.id,
    required this.question,
    required this.phonetic,
    required this.options,
    required this.correctAnswerIndex,
    this.audioPath,
  });

  // Chuyển dữ liệu từ JSON sang Object QuizQuestion
  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      id: json['id'] ?? '',
      question: json['question'] ?? '',
      phonetic: json['phonetic'] ?? '',
      options: List<String>.from(json['options'] ?? []),
      correctAnswerIndex: json['correctAnswerIndex'] ?? 0,
      audioPath: json['audioPath'],
    );
  }
}
