import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/dashboard/presentation/pages/admin_dashboard_page.dart';
import '../../features/profissionais/pages/professionals_page.dart';
import '../../features/profissionais/pages/professional_form_page.dart';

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

    ],
  );
}