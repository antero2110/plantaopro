import 'package:flutter/material.dart';

class RelatoriosPage extends StatelessWidget {
  const RelatoriosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Relatórios'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Central de Relatórios',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            Card(
              child: ListTile(
                leading: const Icon(Icons.people),
                title: const Text('Relatório de Profissionais'),
                subtitle: const Text('Lista completa de profissionais'),
                onTap: () {},
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_month),
                title: const Text('Relatório de Escalas'),
                subtitle: const Text('Plantões cadastrados'),
                onTap: () {},
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.swap_horiz),
                title: const Text('Relatório de Trocas'),
                subtitle: const Text('Solicitações de troca'),
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}