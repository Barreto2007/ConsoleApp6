enum PaymentStatus { pending, paid, overdue }

class MembershipFee {
  final String id;
  final String studentId;
  final double value;
  final DateTime dueDate;
  final PaymentStatus status;
  final String? paymentId;

  MembershipFee({
    required this.id,
    required this.studentId,
    required this.value,
    required this.dueDate,
    required this.status,
    this.paymentId,
  });

  factory MembershipFee.fromJson(Map<String, dynamic> json) {
    return MembershipFee(
      id: json['id'],
      studentId: json['aluno_id'],
      value: json['valor'].toDouble(),
      dueDate: DateTime.parse(json['vencimento']),
      status: _mapPaymentStatus(json['status']),
      paymentId: json['pagamento_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'aluno_id': studentId,
      'valor': value,
      'vencimento': dueDate.toIso8601String(),
      'status': status.toString().split('.').last,
      'pagamento_id': paymentId,
    };
  }

  static PaymentStatus _mapPaymentStatus(String status) {
    switch (status.toLowerCase()) {
      case 'pago':
        return PaymentStatus.paid;
      case 'vencido':
        return PaymentStatus.overdue;
      default:
        return PaymentStatus.pending;
    }
  }
}