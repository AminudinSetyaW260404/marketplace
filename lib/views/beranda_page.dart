import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../bloc/product_cubit.dart';
import '../bloc/product_state.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  String _formatRupiah(double value) => NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  ).format(value);

  Future<void> _confirmClearAll(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus semua data?'),
        content: const Text('Semua daftar produk akan dihapus permanen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      context.read<ProductCubit>().clearAll();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Marketplace Mahasiswa'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Hapus semua data',
            onPressed: () => _confirmClearAll(context),
          ),
        ],
      ),
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) => switch (state) {
          ProductLoading() => const Center(child: CircularProgressIndicator()),
          ProductFailure(:final message) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(message),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => context.read<ProductCubit>().load(),
                  child: const Text('Coba lagi'),
                ),
              ],
            ),
          ),
          ProductLoaded(:final items) when items.isEmpty => const Center(
            child: Text('Belum ada produk. Tekan + untuk menambah.'),
          ),
          ProductLoaded(:final items) => ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(item.title),
                  subtitle: Text('${item.category} • ${item.campusLocation}'),
                  trailing: Text(
                    _formatRupiah(item.price),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              );
            },
          ),
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/tambah'),
        child: const Icon(Icons.add),
      ),
    );
  }
}