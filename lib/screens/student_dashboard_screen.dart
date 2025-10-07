import 'package:flutter/material.dart';

class StudentDashboardScreen extends StatelessWidget {
  const StudentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Minha Área'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO: Implementar logout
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
              icon: Icons.calendar_today,
              label: 'Meus Agendamentos',
              onTap: () {},
            ),
            _buildDashboardCard(
              context,
              icon: Icons.payment,
              label: 'Minhas Mensalidades',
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
              label: 'Enviar Feedback',
              onTap: () {},
            ),
            _buildDashboardCard(
              context,
              icon: Icons.person,
              label: 'Meu Perfil',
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