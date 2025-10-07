import 'package:fitmanager_pro/models/student_model.dart';
import 'package:fitmanager_pro/models/user_model.dart';

class StudentService {
  // Simulação de um banco de dados de alunos aguardando aprovação
  static final List<Student> _pendingStudents = [
    Student(
      id: '101',
      user: User(
        id: '101',
        name: 'Ana Silva',
        email: 'ana.silva@example.com',
        userType: UserType.student,
      ),
      startDate: DateTime.now(),
      approvalStatus: ApprovalStatus.pending,
    ),
    Student(
      id: '102',
      user: User(
        id: '102',
        name: 'Bruno Costa',
        email: 'bruno.costa@example.com',
        userType: UserType.student,
      ),
      startDate: DateTime.now(),
      approvalStatus: ApprovalStatus.pending,
    ),
    Student(
      id: '103',
      user: User(
        id: '103',
        name: 'Carla Dias',
        email: 'carla.dias@example.com',
        userType: UserType.student,
      ),
      startDate: DateTime.now(),
      approvalStatus: ApprovalStatus.pending,
    ),
  ];

  Future<List<Student>> getPendingApprovals() async {
    await Future.delayed(const Duration(seconds: 1)); // Simula latência
    return _pendingStudents;
  }

  Future<void> approveStudent(String studentId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _pendingStudents.removeWhere((student) => student.id == studentId);
    print('Aluno $studentId aprovado!');
  }

  Future<void> rejectStudent(String studentId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _pendingStudents.removeWhere((student) => student.id == studentId);
    print('Aluno $studentId rejeitado!');
  }
}