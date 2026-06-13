import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/widgets/app_sidebar.dart';
import '../providers/professional_provider.dart';

class ProfessionalsPage extends StatelessWidget {
  const ProfessionalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const AppSidebar(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Profissionais',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: () {
                      context.go('/profissionais/novo');
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Novo Profissional'),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: ListView(
                      children: professionals.map((professional) {
                        return Card(
                          child: ListTile(
                            leading: const CircleAvatar(
                              child: Icon(Icons.person),
                            ),
                            title: Text(professional.nome),
                            subtitle: Text(
                              '${professional.cargo} • COREN: ${professional.coren}',
                            ),
                            trailing: const Chip(
                              label: Text('Ativo'),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}