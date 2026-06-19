import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/services/firestore_service.dart';

class ProfessionalFormPage extends StatefulWidget {
  const ProfessionalFormPage({super.key});

  @override
 State<ProfessionalFormPage> createState() =>
      _ProfessionalFormPageState();
}

class _ProfessionalFormPageState
    extends State<ProfessionalFormPage> {
  final firestore = FirestoreService();

  final nomeController = TextEditingController();
  final matriculaController = TextEditingController();
  final corenController = TextEditingController();
  final telefoneController = TextEditingController();

  String cargo = 'Enfermeiro';
  String turno = 'Diurno';
  DateTime dataInicioEscala = DateTime.now();
  
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Novo Profissional'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextFormField(
                    controller: nomeController,
                    decoration: const InputDecoration(
                      labelText: 'Nome',
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller: matriculaController,
                    decoration: const InputDecoration(
                      labelText: 'Matrícula',
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller: corenController,
                    decoration: const InputDecoration(
                      labelText: 'COREN',
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller: telefoneController,
                    decoration: const InputDecoration(
                      labelText: 'Telefone',
                    ),
                  ),

                  const SizedBox(height: 16),

                  DropdownButtonFormField<String>(
                    initialValue: cargo,
                    decoration: const InputDecoration(
                      labelText: 'Cargo',
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Enfermeiro',
                        child: Text('Enfermeiro'),
                      ),
                      DropdownMenuItem(
                        value: 'Técnico',
                        child: Text('Técnico'),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        cargo = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  DropdownButtonFormField<String>(
                    initialValue: turno,
                    decoration: const InputDecoration(
                      labelText: 'Turno',
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Diurno',
                        child: Text(
                          'Diurno (07h às 19h)',
                        ),
                      ),
                      DropdownMenuItem(
                        value: 'Noturno',
                        child: Text(
                          'Noturno (19h às 07h)',
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        turno = value!;
                      });
                    },
                  ),
const SizedBox(height: 16),

ListTile(
  contentPadding: EdgeInsets.zero,
  title: const Text(
    'Data Início da Escala',
  ),
  subtitle: Text(
    '${dataInicioEscala.day}/${dataInicioEscala.month}/${dataInicioEscala.year}',
  ),
  trailing: const Icon(
    Icons.calendar_month,
  ),
  onTap: () async {
    final dataSelecionada =
        await showDatePicker(
      context: context,
      initialDate: dataInicioEscala,
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );

    if (dataSelecionada != null) {
      setState(() {
        dataInicioEscala = dataSelecionada;
      });
    }
  },
),
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () async {
                        try {
await firestore.adicionarProfissional(
  nome: nomeController.text,
  matricula: matriculaController.text,
  coren: corenController.text,
  telefone: telefoneController.text,
  cargo: cargo,
  turno: turno,
  dataInicioEscala: dataInicioEscala,
);

                          if (context.mounted) {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Profissional salvo com sucesso',
                                ),
                              ),
                            );

                            context.go(
                              '/profissionais',
                            );
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Erro: $e',
                                ),
                              ),
                            );
                          }
                        }
                      },
                      child: const Text('Salvar'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}