enum PaymentMethod { billet, pix, credit_card, other }
enum GatewayStatus { pending, approved, failed, refunded }

class Payment {
  final String id;
  final String studentId;
  final double value;
  final PaymentMethod method;
  final DateTime paymentDate;
  final GatewayStatus status;
  final String gateway;

  Payment({
    required this.id,
    required this.studentId,
    required this.value,
    required this.method,
    required this.paymentDate,
    required this.status,
    required this.gateway,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'],
      studentId: json['aluno_id'],
      value: json['valor'].toDouble(),
      method: _mapPaymentMethod(json['metodo']),
      paymentDate: DateTime.parse(json['data_pagamento']),
      status: _mapGatewayStatus(json['status']),
      gateway: json['gateway'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'aluno_id': studentId,
      'valor': value,
      'metodo': method.toString().split('.').last,
      'data_pagamento': paymentDate.toIso8601String(),
      'status': status.toString().split('.').last,
      'gateway': gateway,
    };
  }

  static PaymentMethod _mapPaymentMethod(String method) {
    switch (method.toLowerCase()) {
      case 'boleto':
        return PaymentMethod.billet;
      case 'pix':
        return PaymentMethod.pix;
      case 'cartao_credito':
        return PaymentMethod.credit_card;
      default:
        return PaymentMethod.other;
    }
  }

  static GatewayStatus _mapGatewayStatus(String status) {
    switch (status.toLowerCase()) {
      case 'aprovado':
        return GatewayStatus.approved;
      case 'falhou':
        return GatewayStatus.failed;
      case 'reembolsado':
        return GatewayStatus.refunded;
      default:
        return GatewayStatus.pending;
    }
  }
}