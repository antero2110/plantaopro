import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/widgets/app_sidebar.dart';

class AfastamentosPage extends StatelessWidget {
  const AfastamentosPage({super.key});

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
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Afastamentos',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      FilledButton.icon(
                        onPressed: () {
                          context.go(
                            '/afastamentos/novo',
                          );
                        },
                        icon:
                            const Icon(Icons.add),
                        label: const Text(
                          'Novo Afastamento',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  Expanded(
                    child: StreamBuilder<
                        QuerySnapshot>(
                      stream:
                          FirebaseFirestore.instance
                              .collection(
                                  'afastamentos')
                              .orderBy(
                                'dataInicio',
                                descending: true,
                              )
                              .snapshots(),
                      builder:
                          (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const Center(
                            child:
                                CircularProgressIndicator(),
                          );
                        }

                        final docs =
                            snapshot.data!.docs;

                        if (docs.isEmpty) {
                          return const Center(
                            child: Text(
                              'Nenhum afastamento cadastrado',
                            ),
                          );
                        }

                        return ListView.builder(
                          itemCount: docs.length,
                          itemBuilder:
                              (context, index) {
                            final afastamento =
                                docs[index].data()
                                    as Map<String,
                                        dynamic>;

                            final inicio =
                                (afastamento[
                                        'dataInicio']
                                    as Timestamp)
                                    .toDate();

                            final fim =
                                (afastamento[
                                        'dataFim']
                                    as Timestamp)
                                    .toDate();

                            return Card(
                              child: ListTile(
                                leading: const Icon(
                                  Icons.event_busy,
                                ),
                                title: Text(
                                  afastamento[
                                          'profissionalNome'] ??
                                      '',
                                ),
                                subtitle: Text(
                                  '${afastamento['tipo']}\n'
                                  '${inicio.day}/${inicio.month}/${inicio.year}'
                                  ' até '
                                  '${fim.day}/${fim.month}/${fim.year}',
                                ),
trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      tooltip: 'Editar',
      icon: const Icon(
        Icons.edit,
        color: Colors.blue,
      ),
      onPressed: () {
        context.go(
          '/afastamentos/editar/${docs[index].id}',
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
              content: const Text(
                'Deseja excluir este afastamento?',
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
              .collection(
                'afastamentos',
              )
              .doc(
                docs[index].id,
              )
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