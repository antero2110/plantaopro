import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/troca.dart';
import '../providers/troca_provider.dart';

class NovaTrocaPage extends StatefulWidget {
  const NovaTrocaPage({super.key});

  @override
  State<NovaTrocaPage> createState() => _NovaTrocaPageState();
}

class _NovaTrocaPageState extends State<NovaTrocaPage> {
  final solicitanteController = TextEditingController();
  final destinatarioController = TextEditingController();
  final dataController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nova Solicitação'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SizedBox(
          width: 500,
          child: Column(
            children: [
              TextField(
                controller: solicitanteController,
                decoration: const InputDecoration(
                  labelText: 'Solicitante',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: destinatarioController,
                decoration: const InputDecoration(
                  labelText: 'Destinatário',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: dataController,
                decoration: const InputDecoration(
                  labelText: 'Data do Plantão',
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () {
                  trocas.add(
                    Troca(
                      solicitante: solicitanteController.text,
                      destinatario: destinatarioController.text,
                      dataPlantao: dataController.text,
                      status: 'Pendente',
                    ),
                  );

                  context.go('/trocas');
                },
                child: const Text('Solicitar Troca'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}