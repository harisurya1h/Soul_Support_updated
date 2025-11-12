class BreathingExercise {
  final String id;
  final String title;
  final String description;
  final int durationSeconds;

  BreathingExercise({
    required this.id,
    required this.title,
    required this.description,
    required this.durationSeconds,
  });

  factory BreathingExercise.fromJson(Map<String, dynamic> json) => BreathingExercise(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        durationSeconds: json['durationSeconds'] as int,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'durationSeconds': durationSeconds,
      };
}
