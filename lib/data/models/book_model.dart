class Book {
  final int id;
  final String text;
  final String createdAt;

  Book({
    required this.id,
    required this.text,
    required this.createdAt,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] ?? 0,
      text: json['text'] ?? '',
      createdAt: json['created_at'] ?? DateTime.now().toIso8601String(),
    );
  }
}