// Model đại diện cho một từ vựng thô lấy từ Firebase
class WordModel {
  final String id;
  final String word; // Từ tiếng Anh (VD: abandon)
  final String phonetic; // Phiên âm (VD: /əˈbændən/)
  final String meaning; // Nghĩa tiếng Việt (Đáp án đúng)
  final String? topicId;

  WordModel({
    required this.id,
    required this.word,
    required this.phonetic,
    required this.meaning,
    this.topicId,
  });

  factory WordModel.fromJson(Map<String, dynamic> json) {
    return WordModel(
      id: json['id'] ?? '',
      word: json['word'] ?? '',
      phonetic: json['phonetic'] ?? '',
      meaning: json['meaning'] ?? '',
      topicId: json['topicId'],
    );
  }
}
