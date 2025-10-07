enum UserType { admin, student }

class User {
  final String id;
  final String name;
  final String email;
  final UserType userType;
  final String status;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.userType,
    this.status = 'active',
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['nome'],
      email: json['email'],
      userType: json['tipo_acesso'] == 'Admin' ? UserType.admin : UserType.student,
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': name,
      'email': email,
      'tipo_acesso': userType == UserType.admin ? 'Admin' : 'Aluno',
      'status': status,
    };
  }
}