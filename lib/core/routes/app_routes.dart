import 'package:go_router/go_router.dart';
import '../../presentation/screens/gold_price_page.dart';

class AppRoutes {
  static const String initial = '/';

  static final GoRouter router = GoRouter(
    initialLocation: initial,
    routes: [
      GoRoute(
        path: initial,
        builder: (context, state) => const GoldPricePage(),
      ),
    ],
  );
}
