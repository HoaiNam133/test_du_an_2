// Model đại diện cho một chủ đề học tập
class TopicModel {
  final String id;
  final String title;
  final String icon;
  final int wordCount;

  TopicModel({
    required this.id,
    required this.title,
    required this.icon,
    required this.wordCount,
  });

  factory TopicModel.fromJson(Map<String, dynamic> json) {
    return TopicModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      icon: json['icon'] ?? '',
      wordCount: json['wordCount'] ?? 0,
    );
  }
}
