import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/widgets/app_sidebar.dart';

class EscalasPage extends StatelessWidget {
  const EscalasPage({super.key});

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
                    'Escalas',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 24),

                  FilledButton.icon(
                    onPressed: () {
                      context.go('/escalas/nova');
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Novo Plantão'),
                  ),

                  const SizedBox(height: 12),

                  OutlinedButton.icon(
                    onPressed: () {
                      context.go('/escalas/calendario');
                    },
                    icon: const Icon(Icons.calendar_month),
                    label: const Text('Visualizar Calendário'),
                  ),

                  const SizedBox(height: 24),

                  Expanded(
                    child: StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection('escalas')
                          .orderBy('data')
                          .snapshots(),
                      builder: (context, snapshot) {
                        if (snapshot.hasError) {
                          return Center(
                            child: Text(
                              'Erro: ${snapshot.error}',
                            ),
                          );
                        }

                        if (!snapshot.hasData) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        final docs = snapshot.data!.docs;

                        if (docs.isEmpty) {
                          return const Center(
                            child: Text(
                              'Nenhuma escala cadastrada',
                            ),
                          );
                        }

                        return ListView.builder(
                          itemCount: docs.length,
                          itemBuilder: (context, index) {
                            final escala =
                                docs[index].data()
                                    as Map<String, dynamic>;

                            final data =
                                (escala['data'] as Timestamp)
                                    .toDate();

                            return Card(
                              child: ListTile(
                                leading: const Icon(
                                  Icons.calendar_month,
                                ),
                                title: Text(
                                  escala['profissional'],
                                ),
                                subtitle: Text(
                                  '${data.day}/${data.month}/${data.year} • '
                                  '${escala['horaInicio']} às ${escala['horaFim']}',
                                ),
                                trailing: Row(
                                  mainAxisSize:
                                      MainAxisSize.min,
                                  children: [
                                    Chip(
                                      label: Text(
                                        escala['tipo'],
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete,
                                      ),
                                      onPressed: () async {
                                        await FirebaseFirestore
                                            .instance
                                            .collection(
                                                'escalas')
                                            .doc(
                                              docs[index].id,
                                            )
                                            .delete();
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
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