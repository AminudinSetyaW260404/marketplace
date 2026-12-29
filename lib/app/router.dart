import 'package:go_router/go_router.dart';
import '../views/beranda_page.dart';
import '../views/tambah_product_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const BerandaPage(),
      routes: [
        GoRoute(
          path: 'tambah',
          builder: (context, state) => const TambahProductPage(),
        ),
      ],
    ),
  ],
);