import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/services/firestore_service.dart';

class ProfessionalFormPage extends StatefulWidget {
  const ProfessionalFormPage({super.key});

  @override
  State<ProfessionalFormPage> createState() => _ProfessionalFormPageState();
}

class _ProfessionalFormPageState extends State<ProfessionalFormPage> {
  final nomeController = TextEditingController();
  final corenController = TextEditingController();
  final telefoneController = TextEditingController();
final firestore = FirestoreService();
  String cargo = 'Enfermeiro';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Novo Profissional'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SizedBox(
          width: 500,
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
const SizedBox(height: 24),

FilledButton(
  onPressed: () async {
    try {
    

      await firestore.adicionarProfissional(
        nome: nomeController.text,
        coren: corenController.text,
        telefone: telefoneController.text,
        cargo: cargo,
      );

      

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Salvo com sucesso'),
          ),
        );

        context.go('/profissionais');
      }
    } catch (e) {
      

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
