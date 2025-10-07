import 'package:fitmanager_pro/models/plan_model.dart';
import 'package:fitmanager_pro/models/user_model.dart';

enum ApprovalStatus { pending, approved, rejected }

class Student {
  final String id;
  final User user;
  final Plan? plan;
  final DateTime startDate;
  final ApprovalStatus approvalStatus;
  final bool isActive;

  Student({
    required this.id,
    required this.user,
    this.plan,
    required this.startDate,
    this.approvalStatus = ApprovalStatus.pending,
    this.isActive = false,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      user: User.fromJson(json['usuario']), // Assumes nested user object
      plan: json['plano'] != null ? Plan.fromJson(json['plano']) : null, // Assumes nested plan object
      startDate: DateTime.parse(json['data_inicio']),
      approvalStatus: _mapApprovalStatus(json['status_aprovacao']),
      isActive: json['ativo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'usuario_id': user.id,
      'plano_id': plan?.id,
      'data_inicio': startDate.toIso8601String(),
      'status_aprovacao': approvalStatus.toString().split('.').last,
      'ativo': isActive,
    };
  }

  static ApprovalStatus _mapApprovalStatus(String status) {
    switch (status.toLowerCase()) {
      case 'aprovado':
        return ApprovalStatus.approved;
      case 'rejeitado':
        return ApprovalStatus.rejected;
      default:
        return ApprovalStatus.pending;
    }
  }
}