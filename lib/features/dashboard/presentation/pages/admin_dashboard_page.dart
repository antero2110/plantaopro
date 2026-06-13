import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Administrativo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Wrap(
          spacing: 16,
          runSpacing: 16,
children: [
  GestureDetector(
    onTap: () {
      context.go('/profissionais');
    },
    child: _card('Profissionais', Icons.people),
  ),
  _card('Escalas', Icons.calendar_month),
  _card('Trocas', Icons.swap_horiz),
  _card('Relatórios', Icons.bar_chart),
],
        ),
      ),
    );
  }

  Widget _card(String titulo, IconData icone) {
    return Card(
      child: SizedBox(
        width: 220,
        height: 140,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icone, size: 40),
            const SizedBox(height: 12),
            Text(titulo),
          ],
        ),
      ),
    );
  }
}