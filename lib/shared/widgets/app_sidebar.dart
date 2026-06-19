import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/services/auth_service.dart';

class AppSidebar extends StatelessWidget {
  const AppSidebar({super.key});

  static final AuthService auth = AuthService();

  @override
  Widget build(BuildContext context) {
return Container(
  width: 240,
  color: const Color(0xFF1E293B),
  child: SafeArea(
    child: Column(
      children: [
        const SizedBox(height: 12),

        const Icon(
          Icons.local_hospital,
          color: Colors.white,
          size: 50,
        ),
        

        const SizedBox(height: 12),

        const Text(
          'PlantãoPro',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 40),

        _menuItem(
          context,
          icon: Icons.dashboard,
          titulo: 'Dashboard',
          rota: '/admin',
        ),

        _menuItem(
          context,
          icon: Icons.people,
          titulo: 'Profissionais',
          rota: '/profissionais',
        ),

        _menuItem(
          context,
          icon: Icons.calendar_month,
          titulo: 'Escalas',
          rota: '/escalas',
        ),

        _menuItem(
          context,
          icon: Icons.swap_horiz,
          titulo: 'Trocas',
          rota: '/trocas',
        ),

        _menuItem(
          context,
          icon: Icons.event_busy,
          titulo: 'Afastamentos',
          rota: '/afastamentos',
        ),

        _menuItem(
          context,
          icon: Icons.bar_chart,
          titulo: 'Relatórios',
          rota: '/relatorios',
        ),

        const Spacer(),

        const Divider(
          color: Colors.white24,
        ),

        const Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                child: Icon(Icons.person),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Administrador',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),

        ListTile(
          leading: const Icon(
            Icons.logout,
            color: Colors.white,
          ),
          title: const Text(
            'Sair',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          onTap: () async {
            await auth.logout();

            if (context.mounted) {
              context.go('/login');
            }
          },
        ),

        const SizedBox(height: 8),
      ],
    ),
  ),
);
}

  Widget _menuItem(
    BuildContext context, {
    required IconData icon,
    required String titulo,
    required String rota,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: Colors.white,
      ),
      title: Text(
        titulo,
        style: const TextStyle(
          color: Colors.white,
        ),
      ),
      onTap: () {
        context.go(rota);
      },
    );
  }
}