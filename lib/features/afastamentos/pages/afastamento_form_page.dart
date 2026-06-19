import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/services/firestore_service.dart';

class AfastamentoFormPage extends StatefulWidget {
  const AfastamentoFormPage({super.key});

  @override
  State<AfastamentoFormPage> createState() =>
      _AfastamentoFormPageState();
}

class _AfastamentoFormPageState
    extends State<AfastamentoFormPage> {
  final firestore = FirestoreService();

  String? profissionalId;
  String? profissionalNome;

  String tipo = 'Férias';

  DateTime dataInicio = DateTime.now();
  DateTime dataFim = DateTime.now();

  final observacaoController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Novo Afastamento',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: SizedBox(
            width: 600,
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('profissionais')
                  .orderBy('nome')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                    child:
                        CircularProgressIndicator(),
                  );
                }

                final profissionais =
                    snapshot.data!.docs;

                return SingleChildScrollView(
                  child: Column(
                    children: [
DropdownButtonFormField<String>(
  initialValue: profissionalId,
                        decoration:
                            const InputDecoration(
                          labelText:
                              'Profissional',
                        ),
                        items:
                            profissionais.map((doc) {
                          final p =
                              doc.data()
                                  as Map<String,
                                      dynamic>;

                          return DropdownMenuItem(
                            value: doc.id,
                            child: Text(
                              p['nome'] ?? '',
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          final doc =
                              profissionais.firstWhere(
                            (e) =>
                                e.id == value,
                          );

                          final p =
                              doc.data()
                                  as Map<String,
                                      dynamic>;

                          setState(() {
                            profissionalId =
                                doc.id;

                            profissionalNome =
                                p['nome'];
                          });
                        },
                      ),

                      const SizedBox(
                        height: 16,
                      ),

DropdownButtonFormField<String>(
  initialValue: tipo,
                        decoration:
                            const InputDecoration(
                          labelText: 'Tipo',
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'Férias',
                            child: Text(
                              'Férias',
                            ),
                          ),
                          DropdownMenuItem(
                            value:
                                'Licença Médica',
                            child: Text(
                              'Licença Médica',
                            ),
                          ),
                          DropdownMenuItem(
                            value:
                                'Licença Maternidade',
                            child: Text(
                              'Licença Maternidade',
                            ),
                          ),
                          DropdownMenuItem(
                            value:
                                'Afastamento',
                            child: Text(
                              'Afastamento',
                            ),
                          ),
                          DropdownMenuItem(
                            value:
                                'Treinamento',
                            child: Text(
                              'Treinamento',
                            ),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            tipo = value!;
                          });
                        },
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      ListTile(
                        title: const Text(
                          'Data Início',
                        ),
                        subtitle: Text(
                          '${dataInicio.day}/${dataInicio.month}/${dataInicio.year}',
                        ),
                        trailing: const Icon(
                          Icons.calendar_month,
                        ),
                        onTap: () async {
                          final data =
                              await showDatePicker(
                            context: context,
                            initialDate:
                                dataInicio,
                            firstDate:
                                DateTime(2024),
                            lastDate:
                                DateTime(2035),
                          );

                          if (data != null) {
                            setState(() {
                              dataInicio = data;
                            });
                          }
                        },
                      ),

                      ListTile(
                        title: const Text(
                          'Data Fim',
                        ),
                        subtitle: Text(
                          '${dataFim.day}/${dataFim.month}/${dataFim.year}',
                        ),
                        trailing: const Icon(
                          Icons.calendar_month,
                        ),
                        onTap: () async {
                          final data =
                              await showDatePicker(
                            context: context,
                            initialDate:
                                dataFim,
                            firstDate:
                                DateTime(2024),
                            lastDate:
                                DateTime(2035),
                          );

                          if (data != null) {
                            setState(() {
                              dataFim = data;
                            });
                          }
                        },
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      TextFormField(
                        controller:
                            observacaoController,
                        maxLines: 3,
                        decoration:
                            const InputDecoration(
                          labelText:
                              'Observação',
                        ),
                      ),

                      const SizedBox(
                        height: 24,
                      ),

                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () async {
                            if (profissionalId ==
                                null) {
                              return;
                            }

await firestore.adicionarAfastamento(
  profissionalId: profissionalId!,
  profissionalNome: profissionalNome!,
  tipo: tipo,
  dataInicio: dataInicio,
  dataFim: dataFim,
  observacao:
      observacaoController.text,
);

                            if (context.mounted) {
                              context.go(
                                '/afastamentos',
                              );
                            }
                          },
                          child: const Text(
                            'Salvar',
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}