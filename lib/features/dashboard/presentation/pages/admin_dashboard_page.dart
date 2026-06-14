import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Dashboard Administrativo'),
    ),
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('profissionais')
            .snapshots(),
        builder: (context, profissionaisSnapshot) {
          final totalProfissionais =
              profissionaisSnapshot.data?.docs.length ?? 0;

          return StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('escalas')
                .snapshots(),
            builder: (context, escalasSnapshot) {
              final totalEscalas =
                  escalasSnapshot.data?.docs.length ?? 0;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Visão Geral',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 24),

                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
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
                        titulo: 'Escalas',
                        valor: totalEscalas.toString(),
                        icone: Icons.calendar_month,
                        rota: '/escalas',
                      ),

_dashboardCard(
  context,
  titulo: 'Trocas',
  valor: '0',
  icone: Icons.swap_horiz,
  rota: '/trocas',
),

                      _dashboardCard(
                        context,
                        titulo: 'Relatórios',
                        valor: '-',
                        icone: Icons.bar_chart,
                        rota: '/relatorios',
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
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        context.go(rota);
      },
      child: Card(
        elevation: 3,
        child: SizedBox(
          width: 250,
          height: 170,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  icone,
                  size: 42,
                ),
                const Spacer(),
                Text(
                  valor,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}