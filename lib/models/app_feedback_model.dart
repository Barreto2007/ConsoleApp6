class AppFeedback {
  final String id;
  final String studentId;
  final String category;
  final String comment;
  final int rating;
  final DateTime submissionDate;

  AppFeedback({
    required this.id,
    required this.studentId,
    required this.category,
    required this.comment,
    required this.rating,
    required this.submissionDate,
  });

  factory AppFeedback.fromJson(Map<String, dynamic> json) {
    return AppFeedback(
      id: json['id'],
      studentId: json['aluno_id'],
      category: json['categoria'],
      comment: json['comentario'],
      rating: json['nota'],
      submissionDate: DateTime.parse(json['data_envio']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'aluno_id': studentId,
      'categoria': category,
      'comentario': comment,
      'nota': rating,
      'data_envio': submissionDate.toIso8601String(),
    };
  }
}