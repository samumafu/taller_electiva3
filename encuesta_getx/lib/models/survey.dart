class Survey {
  final String id;
  final String title;
  final List<String> questions;
  final bool active;

  Survey({
    required this.id,
    required this.title,
    List<String>? questions,
    this.active = true,
  }) : questions = questions ?? [];

  Survey copyWith({
    String? title,
    List<String>? questions,
    bool? active,
  }) {
    return Survey(
      id: id,
      title: title ?? this.title,
      questions: questions ?? this.questions,
      active: active ?? this.active,
    );
  }
}
