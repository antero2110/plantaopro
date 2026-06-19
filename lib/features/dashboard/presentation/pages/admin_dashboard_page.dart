import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_sidebar.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const AppSidebar(),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('profissionais')
                    .snapshots(),
                builder: (context, profissionaisSnapshot) {
                  final profissionais =
                      profissionaisSnapshot.data?.docs ?? [];

                  final totalProfissionais =
                      profissionais.length;

return StreamBuilder<QuerySnapshot>(
  stream: FirebaseFirestore.instance
      .collection('afastamentos')
      .snapshots(),
                    builder: (context, trocasSnapshot) {
final afastamentos =
    trocasSnapshot.data?.docs ?? [];

final hoje = DateTime.now();

final afastadosHoje =
    afastamentos.where((doc) {
  final a =
      doc.data() as Map<String, dynamic>;

  final inicio =
      (a['dataInicio'] as Timestamp)
          .toDate();

  final fim =
      (a['dataFim'] as Timestamp)
          .toDate();

  return !hoje.isBefore(inicio) &&
      !hoje.isAfter(fim);
}).length;

final afastamentosFuturos =
    afastamentos.where((doc) {
  final a =
      doc.data() as Map<String, dynamic>;

  final inicio =
      (a['dataInicio'] as Timestamp)
          .toDate();

  return inicio.isAfter(hoje);
}).length;

final plantonistasHoje =
    totalProfissionais -
    afastadosHoje;

                      return Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Dashboard PlantãoPro',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 20),

                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
_dashboardCard(
  context,
  titulo: 'Profissionais',
  valor: totalProfissionais.toString(),
  icone: Icons.people,
  rota: '/profissionais',
),

_dashboardCard(
  context,
  titulo: 'Afastados Hoje',
  valor: afastadosHoje.toString(),
  icone: Icons.event_busy,
  rota: '/afastamentos',
),

_dashboardCard(
  context,
  titulo: 'Plantonistas Hoje',
  valor: plantonistasHoje.toString(),
  icone: Icons.local_hospital,
  rota: '/escalas',
),

_dashboardCard(
  context,
  titulo: 'Trocas Pendentes',
  valor: '0',
  icone: Icons.swap_horiz,
  rota: '/trocas',
),

_dashboardCard(
  context,
  titulo: 'Afastamentos Futuros',
  valor: afastamentosFuturos.toString(),
  icone: Icons.calendar_month,
  rota: '/afastamentos',
),

                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

Widget _dashboardCard(
  BuildContext context, {
  required String titulo,
  required String valor,
  required IconData icone,
  required String rota,
}) {
  return InkWell(
    borderRadius: BorderRadius.circular(20),
    onTap: () {
      context.go(rota);
    },
    child: Container(
      width: 180,
      height: 140,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            Colors.blue.shade700,
            Colors.blue.shade400,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        mainAxisAlignment:
            MainAxisAlignment.center,
        children: [
          Icon(
            icone,
            color: Colors.white,
            size: 24,
          ),

          const SizedBox(height: 8),

          Text(
            valor,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          Text(
            titulo,
            maxLines: 1,
            overflow:
                TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
            ),
          ),
        ],
      ),
    ),
  );
}
}