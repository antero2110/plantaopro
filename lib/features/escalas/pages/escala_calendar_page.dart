import 'package:flutter/material.dart';

import '../../../shared/widgets/app_sidebar.dart';
import '../providers/escala_provider.dart';

class EscalaCalendarPage extends StatelessWidget {
  const EscalaCalendarPage({super.key});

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
                    'Calendário de Escalas',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),

                  Expanded(
                    child: ListView.builder(
                      itemCount: escalas.length,
                      itemBuilder: (context, index) {
                        final escala = escalas[index];

                        return Card(
                          child: ListTile(
                            leading: const Icon(Icons.event),
                            title: Text(escala.profissional),
                            subtitle: Text(
                              '${escala.data.day}/${escala.data.month}/${escala.data.year}'
                              ' • ${escala.horaInicio} às ${escala.horaFim}',
                            ),
                            trailing: Chip(
                              label: Text(escala.tipo),
                            ),
                          ),
                        );
                      },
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