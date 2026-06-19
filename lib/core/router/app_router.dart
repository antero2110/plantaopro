import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/dashboard/presentation/pages/admin_dashboard_page.dart';
import '../../features/profissionais/pages/professionals_page.dart';
import '../../features/profissionais/pages/professional_form_page.dart';
import '../../features/escalas/pages/escalas_page.dart';
import '../../features/escalas/pages/escala_form_page.dart';
import '../../features/escalas/pages/escala_calendar_page.dart';
import '../../features/trocas/pages/trocas_page.dart';
import '../../features/relatorios/pages/relatorios_page.dart';
import '../../features/trocas/pages/troca_form_page.dart';
import '../../features/afastamentos/pages/afastamentos_page.dart';
import '../../features/afastamentos/pages/afastamento_form_page.dart';
import '../../features/profissionais/pages/professional_edit_page.dart';
import '../../features/afastamentos/pages/afastamento_edit_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboardPage(),
      ),
      GoRoute(
  path: '/profissionais',
  builder: (context, state) => const ProfessionalsPage(),
),
GoRoute(
  path: '/profissionais/novo',
  builder: (context, state) => const ProfessionalFormPage(),
),
GoRoute(
  path: '/profissionais/editar/:id',
  builder: (context, state) {
    final id =
        state.pathParameters['id']!;

    return ProfessionalEditPage(
      profissionalId: id,
    );
  },
),
GoRoute(
  path: '/profissionais/editar/:id',
  builder: (context, state) {
    final id = state.pathParameters['id']!;

    return ProfessionalEditPage(
      profissionalId: id,
    );
  },
),
GoRoute(
  path: '/escalas',
  builder: (context, state) => const EscalasPage(),
),

GoRoute(
  path: '/escalas/nova',
  builder: (context, state) => const EscalaFormPage(),
),
GoRoute(
  path: '/escalas/calendario',
  builder: (context, state) =>
      const EscalaCalendarPage(),
),
GoRoute(
  path: '/trocas',
  builder: (context, state) => const TrocasPage(),
),
GoRoute(
  path: '/relatorios',
  builder: (context, state) => const RelatoriosPage(),
),
GoRoute(
  path: '/trocas/nova',
  builder: (context, state) => const TrocaFormPage(),
),
GoRoute(
  path: '/afastamentos',
  builder: (context, state) =>
      const AfastamentosPage(),
),

GoRoute(
  path: '/afastamentos/novo',
  builder: (context, state) =>
      const AfastamentoFormPage(),
),
GoRoute(
  path: '/afastamentos/editar/:id',
  builder: (context, state) =>
      AfastamentoEditPage(
    afastamentoId:
        state.pathParameters['id']!,
  ),
),
    ],
  );
}