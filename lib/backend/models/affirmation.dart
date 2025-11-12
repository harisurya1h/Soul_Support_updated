class Affirmation {
  final String id;
  final String text;
  final String? category;

  Affirmation({required this.id, required this.text, this.category});

  factory Affirmation.fromJson(Map<String, dynamic> json) => Affirmation(
        id: json['id'] as String,
        text: json['text'] as String,
        category: json['category'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'text': text,
        'category': category,
      };
}
