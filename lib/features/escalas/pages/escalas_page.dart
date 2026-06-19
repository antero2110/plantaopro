import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../shared/widgets/app_sidebar.dart';

class EscalasPage extends StatefulWidget {
  const EscalasPage({super.key});

  @override
  State<EscalasPage> createState() => _EscalasPageState();
}

class _EscalasPageState extends State<EscalasPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  bool trabalhaNoDia(
    DateTime dia,
    DateTime inicioEscala,
  ) {
    final diaNormalizado = DateTime(
      dia.year,
      dia.month,
      dia.day,
    );

    final inicioNormalizado = DateTime(
      inicioEscala.year,
      inicioEscala.month,
      inicioEscala.day,
    );

    final diferenca =
        diaNormalizado.difference(
          inicioNormalizado,
        ).inDays;

    return diferenca >= 0 &&
        diferenca % 2 == 0;
  }
  bool estaAfastado(
  DateTime dia,
  String profissionalId,
  List<QueryDocumentSnapshot> afastamentos,
) {
  for (final doc in afastamentos) {
    final a =
        doc.data()
            as Map<String, dynamic>;

    if (a['profissionalId'] !=
        profissionalId) {
      continue;
    }

    final inicio =
        (a['dataInicio'] as Timestamp)
            .toDate();

    final fim =
        (a['dataFim'] as Timestamp)
            .toDate();

    final diaNormalizado = DateTime(
      dia.year,
      dia.month,
      dia.day,
    );

    final inicioNormalizado =
        DateTime(
      inicio.year,
      inicio.month,
      inicio.day,
    );

    final fimNormalizado = DateTime(
      fim.year,
      fim.month,
      fim.day,
    );

    if (!diaNormalizado
            .isBefore(
              inicioNormalizado,
            ) &&
        !diaNormalizado
            .isAfter(
              fimNormalizado,
            )) {
      return true;
    }
  }

  return false;
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const AppSidebar(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('profissionais')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  final profissionais =
                      snapshot.data!.docs;

                  return Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Escala - ${_focusedDay.month}/${_focusedDay.year}',
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 24),

                      Card(
                        child: Padding(
                          padding:
                              const EdgeInsets.all(
                            16,
                          ),
                          child: TableCalendar(
                            firstDay:
                                DateTime(2024),
                            lastDay:
                                DateTime(2035),
                            focusedDay:
                                _focusedDay,
                            selectedDayPredicate:
                                (day) {
                              return isSameDay(
                                _selectedDay,
                                day,
                              );
                            },
                            calendarBuilders: CalendarBuilders(
  defaultBuilder: (context, day, focusedDay) {
    
    final diurnos =
        profissionais.where((doc) {
      final p =
          doc.data()
              as Map<String, dynamic>;

      if (p['turno'] != 'Diurno') {
        return false;
      }

      final inicioTimestamp =
          p['dataInicioEscala'];

      if (inicioTimestamp == null) {
        return false;
      }

      final inicio =
          (inicioTimestamp as Timestamp)
              .toDate();

      return trabalhaNoDia(
        day,
        inicio,
      );
    }).length;

    final noturnos =
        profissionais.where((doc) {
      final p =
          doc.data()
              as Map<String, dynamic>;
            

      if (p['turno'] != 'Noturno') {
        return false;
      }

      final inicioTimestamp =
          p['dataInicioEscala'];

      if (inicioTimestamp == null) {
        return false;
      }

      final inicio =
          (inicioTimestamp as Timestamp)
              .toDate();

      return trabalhaNoDia(
        day,
        inicio,
      );
    }).length;
    final total = diurnos + noturnos;

    return Container(
      margin: const EdgeInsets.all(2),
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,
children: [
  Text(
    '${day.day}',
    style: const TextStyle(
      fontWeight: FontWeight.bold,
    ),
  ),

  if (total > 0)
    Text(
      '👥 $total',
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.bold,
      ),
    ),
],
      ),
    );
  },
),
                            onDaySelected: (
                              selectedDay,
                              focusedDay,
                            ) async  {
                              setState(() {
                                _selectedDay =
                                    selectedDay;
                                _focusedDay =
                                    focusedDay;
                              });
final afastamentosSnapshot =
    await FirebaseFirestore.instance
        .collection('afastamentos')
        .get();
        if (!context.mounted) return;

final afastamentos =
    afastamentosSnapshot.docs;
final diurnos =
    profissionais.where((doc) {
  final p =
      doc.data()
          as Map<String, dynamic>;

  if (p['turno'] != 'Diurno') {
    return false;
  }

  final inicioTimestamp =
      p['dataInicioEscala'];

  if (inicioTimestamp == null) {
    return false;
  }

  final inicio =
      (inicioTimestamp as Timestamp)
          .toDate();

return trabalhaNoDia(
  selectedDay,
  inicio,
) &&
    !estaAfastado(
      selectedDay,
      doc.id,
      afastamentos,
    );
}).toList();

final noturnos =
    profissionais.where((doc) {
  final p =
      doc.data()
          as Map<String, dynamic>;

  if (p['turno'] != 'Noturno') {
    return false;
  }

  final inicioTimestamp =
      p['dataInicioEscala'];

  if (inicioTimestamp == null) {
    return false;
  }

  final inicio =
      (inicioTimestamp as Timestamp)
          .toDate();

return trabalhaNoDia(
  selectedDay,
  inicio,
) &&
    !estaAfastado(
      selectedDay,
      doc.id,
      afastamentos,
    );
}).toList();

                              showDialog(
                                context: context,
                                builder: (_) {
                                  return AlertDialog(
                                    title: Text(
                                      '${selectedDay.day}/${selectedDay.month}/${selectedDay.year}',
                                    ),
                                    content:
                                        SizedBox(
                                      width: 500,
                                      child:
                                          SingleChildScrollView(
                                        child:
                                            Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              '🌞 DIURNO',
                                              style:
                                                  TextStyle(
                                                fontSize:
                                                    18,
                                                fontWeight:
                                                    FontWeight.bold,
                                              ),
                                            ),

                                            const SizedBox(
                                              height:
                                                  8,
                                            ),

                                            if (diurnos
                                                .isEmpty)
                                              const Text(
                                                'Nenhum profissional',
                                              ),

                                            ...diurnos.map(
                                              (
                                                doc,
                                              ) {
                                                final p =
                                                    doc.data()
                                                        as Map<String, dynamic>;

                                                return ListTile(
                                                  leading:
                                                      const Icon(
                                                    Icons.wb_sunny,
                                                  ),
                                                  title:
                                                      Text(
                                                    p['nome'] ??
                                                        '',
                                                  ),
                                                  subtitle:
                                                      Text(
                                                    p['cargo'] ??
                                                        '',
                                                  ),
                                                );
                                              },
                                            ),

                                            const SizedBox(
                                              height:
                                                  24,
                                            ),

                                            const Text(
                                              '🌙 NOTURNO',
                                              style:
                                                  TextStyle(
                                                fontSize:
                                                    18,
                                                fontWeight:
                                                    FontWeight.bold,
                                              ),
                                            ),

                                            const SizedBox(
                                              height:
                                                  8,
                                            ),

                                            if (noturnos
                                                .isEmpty)
                                              const Text(
                                                'Nenhum profissional',
                                              ),

                                            ...noturnos.map(
                                              (
                                                doc,
                                              ) {
                                                final p =
                                                    doc.data()
                                                        as Map<String, dynamic>;

                                                return ListTile(
                                                  leading:
                                                      const Icon(
                                                    Icons.nightlight,
                                                  ),
                                                  title:
                                                      Text(
                                                    p['nome'] ??
                                                        '',
                                                  ),
                                                  subtitle:
                                                      Text(
                                                    p['cargo'] ??
                                                        '',
                                                  ),
                                                );
                                              },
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
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}