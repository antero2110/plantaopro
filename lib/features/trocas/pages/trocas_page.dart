import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/widgets/app_sidebar.dart';

class TrocasPage extends StatelessWidget {
  const TrocasPage({super.key});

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
                    'Trocas de Plantão',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 24),

                  FilledButton.icon(
                    onPressed: () {
                      context.go('/trocas/nova');
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Nova Troca'),
                  ),

                  const SizedBox(height: 24),

                  Expanded(
                    child: StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection('trocas')
                          .orderBy(
                            'criadoEm',
                            descending: true,
                          )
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
                              'Nenhuma troca cadastrada',
                            ),
                          );
                        }

                        return ListView.builder(
                          itemCount: docs.length,
                          itemBuilder: (context, index) {
                            final troca =
                                docs[index].data()
                                    as Map<String, dynamic>;

                            return Card(
                              child: ListTile(
                                leading: const Icon(
                                  Icons.swap_horiz,
                                ),
                                title: Text(
                                  troca['solicitante'],
                                ),
                                subtitle: Text(
                                  'Troca com ${troca['destinatario']} • ${troca['dataPlantao']}',
                                ),
trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    Chip(
      backgroundColor:
          troca['status'] == 'Aprovada'
              ? Colors.green.shade100
              : troca['status'] == 'Recusada'
                  ? Colors.red.shade100
                  : Colors.orange.shade100,
      label: Text(
        troca['status'] ?? '',
      ),
    ),

    if (troca['status'] == 'Pendente')
      IconButton(
        tooltip: 'Aprovar',
        icon: const Icon(
          Icons.check_circle,
          color: Colors.green,
        ),
        onPressed: () async {
          await FirebaseFirestore.instance
              .collection('trocas')
              .doc(docs[index].id)
              .update({
            'status': 'Aprovada',
          });
        },
      ),

    if (troca['status'] == 'Pendente')
      IconButton(
        tooltip: 'Recusar',
        icon: const Icon(
          Icons.cancel,
          color: Colors.red,
        ),
        onPressed: () async {
          await FirebaseFirestore.instance
              .collection('trocas')
              .doc(docs[index].id)
              .update({
            'status': 'Recusada',
          });
        },
      ),

IconButton(
  tooltip: 'Excluir',
  icon: const Icon(
    Icons.delete,
    color: Colors.red,
  ),
  onPressed: () async {
    final confirmar =
        await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Confirmar exclusão',
          ),
          content: const Text(
            'Deseja excluir esta troca?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  false,
                );
              },
              child: const Text(
                'Cancelar',
              ),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  true,
                );
              },
              child: const Text(
                'Excluir',
              ),
            ),
          ],
        );
      },
    );

    if (confirmar == true) {
      await FirebaseFirestore.instance
          .collection('trocas')
          .doc(docs[index].id)
          .delete();
    }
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