import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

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
                    'Calendário de Escalas',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 24),

                  Expanded(
                    child: StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection('profissionais')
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

                        final profissionais = snapshot.data!.docs;

                        return GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 7,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),
                          itemCount: 31,
                          itemBuilder: (context, index) {
                            final dia = index + 1;

                            final profissionaisDoDia =
                                profissionais.where((doc) {
                              final p =
                                  doc.data() as Map<String, dynamic>;

                              final escala = p['escala'] ?? '';

                              if (escala == 'Par') {
                                return dia % 2 == 0;
                              }

                              return dia % 2 != 0;
                            }).toList();

                            final diurnos =
                                profissionaisDoDia.where((doc) {
                              final p =
                                  doc.data() as Map<String, dynamic>;

                              return p['turno'] == 'Diurno';
                            }).length;

                            final noturnos =
                                profissionaisDoDia.where((doc) {
                              final p =
                                  doc.data() as Map<String, dynamic>;

                              return p['turno'] == 'Noturno';
                            }).length;

                            return Card(
                              child: InkWell(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (_) {
                                      return AlertDialog(
                                        title: Text(
                                          'Plantões do dia $dia',
                                        ),
                                        content: SizedBox(
                                          width: 500,
                                          child: SingleChildScrollView(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                const Text(
                                                  '🌞 DIURNO',
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight:
                                                        FontWeight.bold,
                                                  ),
                                                ),

                                                const SizedBox(height: 8),

                                                ...profissionaisDoDia
                                                    .where((doc) {
                                                  final p = doc.data()
                                                      as Map<String,
                                                          dynamic>;

                                                  return p['turno'] ==
                                                      'Diurno';
                                                }).map((doc) {
                                                  final p = doc.data()
                                                      as Map<String,
                                                          dynamic>;

                                                  return Card(
                                                    child: ListTile(
                                                      leading: const Icon(
                                                        Icons.wb_sunny,
                                                      ),
                                                      title: Text(
                                                        p['nome'] ?? '',
                                                      ),
                                                      subtitle: Text(
                                                        '${p['cargo'] ?? '-'}\n'
                                                        'Matrícula: ${p['matricula'] ?? '-'}',
                                                      ),
                                                    ),
                                                  );
                                                }),

                                                const SizedBox(height: 20),

                                                const Text(
                                                  '🌙 NOTURNO',
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight:
                                                        FontWeight.bold,
                                                  ),
                                                ),

                                                const SizedBox(height: 8),

                                                ...profissionaisDoDia
                                                    .where((doc) {
                                                  final p = doc.data()
                                                      as Map<String,
                                                          dynamic>;

                                                  return p['turno'] ==
                                                      'Noturno';
                                                }).map((doc) {
                                                  final p = doc.data()
                                                      as Map<String,
                                                          dynamic>;

                                                  return Card(
                                                    child: ListTile(
                                                      leading: const Icon(
                                                        Icons.nightlight,
                                                      ),
                                                      title: Text(
                                                        p['nome'] ?? '',
                                                      ),
                                                      subtitle: Text(
                                                        '${p['cargo'] ?? '-'}\n'
                                                        'Matrícula: ${p['matricula'] ?? '-'}',
                                                      ),
                                                    ),
                                                  );
                                                }),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.all(8),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        dia.toString(),
                                        style: const TextStyle(
                                          fontWeight:
                                              FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                      ),

                                      const SizedBox(height: 10),

                                      Text(
                                        '🌞 $diurnos',
                                        style: const TextStyle(
                                          fontSize: 16,
                                        ),
                                      ),

                                      Text(
                                        '🌙 $noturnos',
                                        style: const TextStyle(
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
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