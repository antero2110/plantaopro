import 'package:cloud_firestore/cloud_firestore.dart';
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
  String? solicitante;
String? destinatario;

DateTime dataPlantao = DateTime.now();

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
              StreamBuilder<QuerySnapshot>(
  stream: FirebaseFirestore.instance
      .collection('profissionais')
      .snapshots(),
  builder: (context, snapshot) {
    if (!snapshot.hasData) {
      return const CircularProgressIndicator();
    }

    final profissionais =
        snapshot.data!.docs;

    return Column(
      children: [
        DropdownButtonFormField<String>(
          initialValue: solicitante,
          decoration: const InputDecoration(
            labelText: 'Solicitante',
          ),
          items: profissionais.map((doc) {
            final p =
                doc.data()
                    as Map<String, dynamic>;

return DropdownMenuItem<String>(
  value: p['nome'].toString(),
  child: Text(
    p['nome'].toString(),
  ),
);
          }).toList(),
          onChanged: (value) {
            setState(() {
              solicitante = value;
            });
          },
        ),

        const SizedBox(height: 16),

        DropdownButtonFormField<String>(
          initialValue: destinatario,
          decoration: const InputDecoration(
            labelText: 'Destinatário',
          ),
          items: profissionais.map((doc) {
            final p =
                doc.data()
                    as Map<String, dynamic>;

return DropdownMenuItem<String>(
  value: p['nome'].toString(),
  child: Text(
    p['nome'].toString(),
  ),
);
          }).toList(),
          onChanged: (value) {
            setState(() {
              destinatario = value;
            });
          },
        ),

        const SizedBox(height: 16),

        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text(
            'Data do Plantão',
          ),
          subtitle: Text(
            '${dataPlantao.day}/${dataPlantao.month}/${dataPlantao.year}',
          ),
          trailing: const Icon(
            Icons.calendar_month,
          ),
          onTap: () async {
            final data =
                await showDatePicker(
              context: context,
              initialDate:
                  dataPlantao,
              firstDate:
                  DateTime(2024),
              lastDate:
                  DateTime(2035),
            );

            if (data != null) {
              setState(() {
                dataPlantao = data;
              });
            }
          },
        ),

        const SizedBox(height: 24),

        FilledButton(
          onPressed: () async {
            if (solicitante == null ||
                destinatario == null) {
              return;
            }

            await firestore
                .adicionarTroca(
              solicitante:
                  solicitante!,
              destinatario:
                  destinatario!,
              dataPlantao:
                  '${dataPlantao.day}/${dataPlantao.month}/${dataPlantao.year}',
              status: 'Pendente',
            );

            if (context.mounted) {
              context.go('/trocas');
            }
          },
          child: const Text(
            'Salvar',
          ),
        ),
      ],
    );
  },
),
            ],
          ),
        ),
      ),
    );
  }
}