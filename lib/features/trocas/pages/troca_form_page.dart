import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/services/firestore_service.dart';

class TrocaFormPage extends StatefulWidget {
  const TrocaFormPage({super.key});

  @override
  State<TrocaFormPage> createState() => _TrocaFormPageState();
}

class _TrocaFormPageState extends State<TrocaFormPage> {
  final firestore = FirestoreService();

  final solicitanteController = TextEditingController();
  final destinatarioController = TextEditingController();
  final dataController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nova Troca'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SizedBox(
          width: 500,
          child: Column(
            children: [
              TextFormField(
                controller: solicitanteController,
                decoration: const InputDecoration(
                  labelText: 'Solicitante',
                ),
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: destinatarioController,
                decoration: const InputDecoration(
                  labelText: 'Destinatário',
                ),
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: dataController,
                decoration: const InputDecoration(
                  labelText: 'Data do Plantão',
                ),
              ),

              const SizedBox(height: 24),

FilledButton(
  onPressed: () async {
    try {
      print('BOTAO CLICADO');

      await firestore.adicionarTroca(
        solicitante: solicitanteController.text,
        destinatario: destinatarioController.text,
        dataPlantao: dataController.text,
        status: 'Pendente',
      );

      print('TROCA SALVA NO FIRESTORE');

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Troca salva com sucesso'),
          ),
        );

        context.go('/trocas');
      }
    } catch (e) {
      print('ERRO AO SALVAR TROCA: $e');

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro: $e'),
          ),
        );
      }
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