import 'package:fitmanager_pro/screens/pending_approvals_screen.dart';
import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Painel do Admin'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO: Implementar logout e navegar para a tela de login
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            _buildDashboardCard(
              context,
              icon: Icons.person_add,
              label: 'Aprovar Alunos',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const PendingApprovalsScreen(),
                  ),
                );
              },
            ),
            _buildDashboardCard(
              context,
              icon: Icons.group,
              label: 'Gerenciar Alunos',
              onTap: () {},
            ),
            _buildDashboardCard(
              context,
              icon: Icons.payment,
              label: 'Financeiro',
              onTap: () {},
            ),
            _buildDashboardCard(
              context,
              icon: Icons.calendar_today,
              label: 'Agendamentos',
              onTap: () {},
            ),
            _buildDashboardCard(
              context,
              icon: Icons.message,
              label: 'Mensagens',
              onTap: () {},
            ),
            _buildDashboardCard(
              context,
              icon: Icons.newspaper,
              label: 'Notícias',
              onTap: () {},
            ),
             _buildDashboardCard(
              context,
              icon: Icons.feedback,
              label: 'Feedbacks',
              onTap: () {},
            ),
            _buildDashboardCard(
              context,
              icon: Icons.settings,
              label: 'Configurações',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardCard(BuildContext context, {required IconData icon, required String label, required VoidCallback onTap}) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}