class Gym {
  final String id;
  final String name;
  final String cnpj;
  final String bankAccount;
  final String pixKey;
  final String? gatewayApiKey;
  final String? gatewaySecret;
  final bool isNewsModuleActive;

  Gym({
    required this.id,
    required this.name,
    required this.cnpj,
    required this.bankAccount,
    required this.pixKey,
    this.gatewayApiKey,
    this.gatewaySecret,
    required this.isNewsModuleActive,
  });

  factory Gym.fromJson(Map<String, dynamic> json) {
    return Gym(
      id: json['id'],
      name: json['nome'],
      cnpj: json['cnpj'],
      bankAccount: json['conta_bancaria'],
      pixKey: json['chave_pix'],
      gatewayApiKey: json['gateway_api_key'],
      gatewaySecret: json['gateway_secret'],
      isNewsModuleActive: json['modulo_noticias_ativo'] == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': name,
      'cnpj': cnpj,
      'conta_bancaria': bankAccount,
      'chave_pix': pixKey,
      'gateway_api_key': gatewayApiKey,
      'gateway_secret': gatewaySecret,
      'modulo_noticias_ativo': isNewsModuleActive ? 1 : 0,
    };
  }
}