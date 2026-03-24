class SecureNoteModel {
  final String id;
  String title;
  String content;
  bool isFavorite;

  SecureNoteModel({
    required this.id,
    required this.title,
    required this.content,
    this.isFavorite = false,
  });

  SecureNoteModel copyWith({
    String? title,
    String? content,
    bool? isFavorite,
  }) {
    return SecureNoteModel(
      id: id,
      title: title ?? this.title,
      content: content ?? this.content,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'isFavorite': isFavorite,
    };
  }

  factory SecureNoteModel.fromMap(Map<String, dynamic> map) {
    return SecureNoteModel(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      isFavorite: map['isFavorite'] ?? false,
    );
  }

  bool get isContentValid => content.length <= 1000;

  String get characterCountStatus => '${content.length}/1000';
}