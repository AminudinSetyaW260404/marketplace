import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app/router.dart';
import 'bloc/product_cubit.dart';
import 'data/app_db.dart';
import 'repositories/local_product_repository.dart';
import 'repositories/product_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = await openAppDb();

  runApp(
    RepositoryProvider<ProductRepository>(
      create: (_) => LocalProductRepository(db),
      child: BlocProvider(
        create: (ctx) => ProductCubit(ctx.read<ProductRepository>())..load(),
        child: const MarketplaceApp(),
      ),
    ),
  );
}

class MarketplaceApp extends StatelessWidget {
  const MarketplaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Marketplace Mahasiswa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B2A4A)),
        scaffoldBackgroundColor: const Color(0xFFF0F3F8),
      ),
      routerConfig: appRouter,
    );
  }
}