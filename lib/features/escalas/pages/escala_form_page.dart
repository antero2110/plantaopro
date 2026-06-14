import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/services/firestore_service.dart';

class EscalaFormPage extends StatefulWidget {
  const EscalaFormPage({super.key});

  @override
  State<EscalaFormPage> createState() => _EscalaFormPageState();
}

class _EscalaFormPageState extends State<EscalaFormPage> {
  final firestore = FirestoreService();

  String? profissionalSelecionado;

  final horaInicioController = TextEditingController();
  final horaFimController = TextEditingController();

  DateTime data = DateTime.now();

  String tipo = 'Diurno';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Novo Plantão'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SizedBox(
          width: 500,
          child: Column(
            children: [
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('profissionais')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const CircularProgressIndicator();
                  }

                  return DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Profissional',
                    ),
                    items: snapshot.data!.docs.map((doc) {
                      final profissional =
                          doc.data() as Map<String, dynamic>;

                      return DropdownMenuItem<String>(
                        value: profissional['nome'],
                        child: Text(profissional['nome']),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        profissionalSelecionado = value;
                      });
                    },
                  );
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: horaInicioController,
                decoration: const InputDecoration(
                  labelText: 'Hora Início',
                ),
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: horaFimController,
                decoration: const InputDecoration(
                  labelText: 'Hora Fim',
                ),
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                initialValue: tipo,
                decoration: const InputDecoration(
                  labelText: 'Tipo',
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Diurno',
                    child: Text('Diurno'),
                  ),
                  DropdownMenuItem(
                    value: 'Noturno',
                    child: Text('Noturno'),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    tipo = value!;
                  });
                },
              ),

              const SizedBox(height: 24),

              FilledButton(
                onPressed: () async {
                  await firestore.adicionarEscala(
                    profissional: profissionalSelecionado ?? '',
                    data: data,
                    horaInicio: horaInicioController.text,
                    horaFim: horaFimController.text,
                    tipo: tipo,
                  );

                  if (context.mounted) {
                    context.go('/escalas');
                  }
                },
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}