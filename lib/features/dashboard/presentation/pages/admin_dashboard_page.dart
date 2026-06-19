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

                  final totalDiurnos =
                      profissionais.where((doc) {
                    final p =
                        doc.data() as Map<String, dynamic>;

                    return p['turno'] == 'Diurno';
                  }).length;

                  final totalNoturnos =
                      profissionais.where((doc) {
                    final p =
                        doc.data() as Map<String, dynamic>;

                    return p['turno'] == 'Noturno';
                  }).length;

                  return StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('trocas')
                        .snapshots(),
                    builder: (context, trocasSnapshot) {
                      final trocas =
                          trocasSnapshot.data?.docs ?? [];

                      final totalTrocas =
                          trocas.length;

                      final trocasPendentes =
                          trocas.where((doc) {
                        final t =
                            doc.data() as Map<String, dynamic>;

                        return t['status'] == 'Pendente';
                      }).length;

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
                                valor:
                                    totalProfissionais.toString(),
                                icone: Icons.people,
                                rota: '/profissionais',
                              ),

                              _dashboardCard(
                                context,
                                titulo: 'Diurnos',
                                valor:
                                    totalDiurnos.toString(),
                                icone: Icons.wb_sunny,
                                rota: '/escalas',
                              ),

                              _dashboardCard(
                                context,
                                titulo: 'Noturnos',
                                valor:
                                    totalNoturnos.toString(),
                                icone: Icons.nightlight,
                                rota: '/escalas',
                              ),

                              _dashboardCard(
                                context,
                                titulo: 'Trocas',
                                valor:
                                    totalTrocas.toString(),
                                icone: Icons.swap_horiz,
                                rota: '/trocas',
                              ),

                              _dashboardCard(
                                context,
                                titulo: 'Pendentes',
                                valor:
                                    trocasPendentes.toString(),
                                icone: Icons.warning,
                                rota: '/trocas',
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