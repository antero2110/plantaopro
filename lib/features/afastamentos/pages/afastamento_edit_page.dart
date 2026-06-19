import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AfastamentoEditPage extends StatefulWidget {
  final String afastamentoId;

  const AfastamentoEditPage({
    super.key,
    required this.afastamentoId,
  });

  @override
  State<AfastamentoEditPage> createState() =>
      _AfastamentoEditPageState();
}

class _AfastamentoEditPageState
    extends State<AfastamentoEditPage> {
  bool carregando = true;

  String? profissionalId;
  String? profissionalNome;

  String tipo = 'Férias';

  DateTime dataInicio = DateTime.now();
  DateTime dataFim = DateTime.now();

  final observacaoController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  Future<void> carregarDados() async {
    final doc =
        await FirebaseFirestore.instance
            .collection('afastamentos')
            .doc(widget.afastamentoId)
            .get();
            

    final dados = doc.data();

    if (dados == null) return;
    

    setState(() {
      profissionalId =
          dados['profissionalId'];

      profissionalNome =
          dados['profissionalNome'];

      tipo = dados['tipo'];

      dataInicio =
          (dados['dataInicio']
                  as Timestamp)
              .toDate();

      dataFim =
          (dados['dataFim']
                  as Timestamp)
              .toDate();

      observacaoController.text =
          dados['observacao'] ?? '';

      carregando = false;
    });
  }
@override
Widget build(BuildContext context) {
  if (carregando) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  return Scaffold(
    appBar: AppBar(
      title: const Text(
        'Editar Afastamento',
      ),
    ),
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: SizedBox(
          width: 600,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  initialValue: profissionalNome,
                  enabled: false,
                  decoration: const InputDecoration(
                    labelText: 'Profissional',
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
                      value: 'Férias',
                      child: Text('Férias'),
                    ),
                    DropdownMenuItem(
                      value: 'Licença Médica',
                      child: Text('Licença Médica'),
                    ),
                    DropdownMenuItem(
                      value: 'Licença Maternidade',
                      child: Text('Licença Maternidade'),
                    ),
                    DropdownMenuItem(
                      value: 'Afastamento',
                      child: Text('Afastamento'),
                    ),
                    DropdownMenuItem(
                      value: 'Treinamento',
                      child: Text('Treinamento'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      tipo = value!;
                    });
                  },
                ),

                const SizedBox(height: 16),

                ListTile(
                  title: const Text('Data Início'),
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
                      initialDate: dataInicio,
                      firstDate: DateTime(2024),
                      lastDate: DateTime(2035),
                    );

                    if (data != null) {
                      setState(() {
                        dataInicio = data;
                      });
                    }
                  },
                ),

                ListTile(
                  title: const Text('Data Fim'),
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
                      initialDate: dataFim,
                      firstDate: DateTime(2024),
                      lastDate: DateTime(2035),
                    );

                    if (data != null) {
                      setState(() {
                        dataFim = data;
                      });
                    }
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: observacaoController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Observação',
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () async {
                      await FirebaseFirestore
                          .instance
                          .collection(
                            'afastamentos',
                          )
                          .doc(
                            widget.afastamentoId,
                          )
                          .update({
                        'tipo': tipo,
                        'dataInicio':
                            Timestamp.fromDate(
                          dataInicio,
                        ),
                        'dataFim':
                            Timestamp.fromDate(
                          dataFim,
                        ),
                        'observacao':
                            observacaoController
                                .text,
                      });

                      if (context.mounted) {
                        context.go(
                          '/afastamentos',
                        );
                      }
                    },
                    child: const Text(
                      'Salvar Alterações',
                    ),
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