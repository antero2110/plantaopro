import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/widgets/app_sidebar.dart';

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
                    child: StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection('profissionais')
                          .orderBy('criadoEm', descending: true)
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
                              'Nenhum profissional cadastrado',
                            ),
                          );
                        }

                        return ListView.builder(
                          itemCount: docs.length,
                          itemBuilder: (context, index) {
                            final profissional =
                                docs[index].data() as Map<String, dynamic>;

return Card(
  child: ListTile(
    leading: const CircleAvatar(
      child: Icon(Icons.person),
    ),
    title: Text(
      profissional['nome'] ?? '',
    ),
    subtitle: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${profissional['cargo']} • COREN: ${profissional['coren']}',
        ),
        Text(
          'Matrícula: ${profissional['matricula'] ?? '-'}',
        ),
        Text(
          'Turno: ${profissional['turno'] ?? '-'}',
        ),
        Text(
          'Escala: ${profissional['escala'] ?? '-'}',
        ),
      ],
    ),
trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    const Chip(
      label: Text('Ativo'),
    ),

    IconButton(
      tooltip: 'Editar',
      icon: const Icon(
        Icons.edit,
        color: Colors.blue,
      ),
      onPressed: () {
        context.go(
          '/profissionais/editar/${docs[index].id}',
        );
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
          content: Text(
            'Deseja excluir ${profissional['nome']}?',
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
          .collection('profissionais')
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