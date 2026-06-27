import 'dart:convert';

class Note {
  final String id;
  String title;
  String content;
  DateTime lastModified;
  int colorValue;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.lastModified,
    required this.colorValue,
  });

  factory Note.create({
    required String title,
    required String content,
    required int colorValue,
  }) {
    return Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      content: content,
      lastModified: DateTime.now(),
      colorValue: colorValue,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'lastModified': lastModified.toIso8601String(),
      'colorValue': colorValue,
    };
  }

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      lastModified: DateTime.parse(json['lastModified'] as String),
      colorValue: json['colorValue'] as int,
    );
  }

  String toJsonString() => jsonEncode(toJson());

  factory Note.fromJsonString(String jsonString) =>
      Note.fromJson(jsonDecode(jsonString) as Map<String, dynamic>);

  Note copyWith({
    String? title,
    String? content,
    int? colorValue,
  }) {
    return Note(
      id: id,
      title: title ?? this.title,
      content: content ?? this.content,
      lastModified: DateTime.now(),
      colorValue: colorValue ?? this.colorValue,
    );
  }
}
