class News {
  final String id;
  final String academyId;
  final String title;
  final String body;
  final String? imageUrl;
  final String category;
  final DateTime publicationDate;
  final bool isActive;

  News({
    required this.id,
    required this.academyId,
    required this.title,
    required this.body,
    this.imageUrl,
    required this.category,
    required this.publicationDate,
    this.isActive = true,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      academyId: json['academia_id'],
      title: json['titulo'],
      body: json['corpo'],
      imageUrl: json['imagem_url'],
      category: json['categoria'],
      publicationDate: DateTime.parse(json['data_publicacao']),
      isActive: json['ativo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'academia_id': academyId,
      'titulo': title,
      'corpo': body,
      'imagem_url': imageUrl,
      'categoria': category,
      'data_publicacao': publicationDate.toIso8601String(),
      'ativo': isActive,
    };
  }
}