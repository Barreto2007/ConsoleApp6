class Plan {
  final String id;
  final String name;
  final double value;
  final int durationInMonths;
  final String description;

  Plan({
    required this.id,
    required this.name,
    required this.value,
    required this.durationInMonths,
    required this.description,
  });

  factory Plan.fromJson(Map<String, dynamic> json) {
    return Plan(
      id: json['id'],
      name: json['nome'],
      value: json['valor'].toDouble(),
      durationInMonths: json['duracao'],
      description: json['descricao'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': name,
      'valor': value,
      'duracao': durationInMonths,
      'descricao': description,
    };
  }
}