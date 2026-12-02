import 'package:almohandez_app/core/routing/routes.dart';
import 'package:almohandez_app/features/auth/sign_up/presentation/screens/sign_up_screen.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  final GoRouter router = GoRouter(
    initialLocation: Routes.splash,
    routes: [
      GoRoute(
        path: Routes.signUp,
        builder: (context, builder) => SignUpScreen(),
      ),
    ],
  );
}
