import 'package:fitmanager_pro/models/student_model.dart';
import 'package:fitmanager_pro/services/student_service.dart';
import 'package:flutter/material.dart';

class PendingApprovalsScreen extends StatefulWidget {
  const PendingApprovalsScreen({super.key});

  @override
  State<PendingApprovalsScreen> createState() => _PendingApprovalsScreenState();
}

class _PendingApprovalsScreenState extends State<PendingApprovalsScreen> {
  final StudentService _studentService = StudentService();
  late Future<List<Student>> _pendingStudentsFuture;

  @override
  void initState() {
    super.initState();
    _loadPendingStudents();
  }

  void _loadPendingStudents() {
    _pendingStudentsFuture = _studentService.getPendingApprovals();
  }

  void _approve(String studentId) {
    _studentService.approveStudent(studentId).then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Aluno aprovado!'), backgroundColor: Colors.green),
      );
      setState(() {
        _loadPendingStudents(); // Recarrega a lista
      });
    });
  }

  void _reject(String studentId) {
    _studentService.rejectStudent(studentId).then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Aluno rejeitado.'), backgroundColor: Colors.orange),
      );
      setState(() {
        _loadPendingStudents(); // Recarrega a lista
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aprovar Novos Alunos'),
      ),
      body: FutureBuilder<List<Student>>(
        future: _pendingStudentsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Nenhum aluno aguardando aprovação.'));
          }

          final students = snapshot.data!;
          return ListView.builder(
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = students[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: ListTile(
                  title: Text(student.user.name),
                  subtitle: Text(student.user.email),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: () => _approve(student.id),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () => _reject(student.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}