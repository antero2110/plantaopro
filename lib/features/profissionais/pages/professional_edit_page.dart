import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfessionalEditPage extends StatefulWidget {
  final String profissionalId;

  const ProfessionalEditPage({
    super.key,
    required this.profissionalId,
  });

  @override
  State<ProfessionalEditPage> createState() =>
      _ProfessionalEditPageState();
}

class _ProfessionalEditPageState
    extends State<ProfessionalEditPage> {
  final nomeController = TextEditingController();
  final matriculaController =
      TextEditingController();
  final corenController =
      TextEditingController();
  final telefoneController =
      TextEditingController();

  String cargo = 'Enfermeiro';
  String turno = 'Diurno';
  DateTime dataInicioEscala =
      DateTime.now();

  bool carregando = true;

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  Future<void> carregarDados() async {
    final doc =
        await FirebaseFirestore.instance
            .collection('profissionais')
            .doc(widget.profissionalId)
            .get();

    final dados = doc.data();

    if (dados == null) return;

    nomeController.text =
        dados['nome'] ?? '';

    matriculaController.text =
        dados['matricula'] ?? '';

    corenController.text =
        dados['coren'] ?? '';

    telefoneController.text =
        dados['telefone'] ?? '';

    cargo =
        dados['cargo'] ?? 'Enfermeiro';

    turno =
        dados['turno'] ?? 'Diurno';

    dataInicioEscala =
        (dados['dataInicioEscala']
                as Timestamp)
            .toDate();

    setState(() {
      carregando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (carregando) {
      return const Scaffold(
        body: Center(
          child:
              CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Editar Profissional'),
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
                    controller:
                        nomeController,
                    decoration:
                        const InputDecoration(
                      labelText: 'Nome',
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller:
                        matriculaController,
                    decoration:
                        const InputDecoration(
                      labelText: 'Matrícula',
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller:
                        corenController,
                    decoration:
                        const InputDecoration(
                      labelText: 'COREN',
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller:
                        telefoneController,
                    decoration:
                        const InputDecoration(
                      labelText: 'Telefone',
                    ),
                  ),

                  const SizedBox(height: 16),

                  DropdownButtonFormField<String>(
                    initialValue: cargo,
                    decoration:
                        const InputDecoration(
                      labelText: 'Cargo',
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Enfermeiro',
                        child:
                            Text('Enfermeiro'),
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
                    decoration:
                        const InputDecoration(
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

                  const SizedBox(height: 24),

                  FilledButton(
                    onPressed: () async {
                      await FirebaseFirestore
                          .instance
                          .collection(
                              'profissionais')
                          .doc(widget
                              .profissionalId)
                          .update({
                        'nome':
                            nomeController.text,
                        'matricula':
                            matriculaController
                                .text,
                        'coren':
                            corenController.text,
                        'telefone':
                            telefoneController
                                .text,
                        'cargo': cargo,
                        'turno': turno,
                        'dataInicioEscala':
                            Timestamp.fromDate(
                          dataInicioEscala,
                        ),
                      });

                      if (context.mounted) {
                        context.go(
                          '/profissionais',
                        );
                      }
                    },
                    child:
                        const Text('Salvar'),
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