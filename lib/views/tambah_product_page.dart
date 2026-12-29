import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/product_cubit.dart';
import '../domain/product_validators.dart';
import '../models/product_model.dart';

class TambahProductPage extends StatefulWidget {
  const TambahProductPage({super.key});

  @override
  State<TambahProductPage> createState() => _TambahProductPageState();
}

class _TambahProductPageState extends State<TambahProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _price = TextEditingController();
  final _condition = TextEditingController();
  String? _category;
  String? _campusLocation;

  static const _categories = [
    'Buku Kuliah',
    'Perlengkapan Kos',
    'Elektronik',
    'Pakaian',
    'Lainnya',
  ];

  static const _locations = [
    'Kampus 1 UAD',
    'Kampus 2 UAD',
    'Kampus 3 UAD',
    'Kampus 4 UAD',
    'Kampus 5 UAD',
  ];

  @override
  void dispose() {
    _title.dispose();
    _price.dispose();
    _condition.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final newProduct = ProductModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      sellerId: '2200016151',
      sellerName: 'Aminuddin Setwa',
      isSellerVerified: true,
      title: _title.text.trim(),
      category: _category!,
      price: double.parse(_price.text.trim()),
      condition: _condition.text.trim(),
      campusLocation: _campusLocation!,
    );

    context.read<ProductCubit>().add(newProduct);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Produk berhasil ditambahkan')),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Produk')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'Nama Produk'),
              validator: (v) => validateRequired(v, 'Nama produk'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _price,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Harga',
                prefixText: 'Rp ',
              ),
              validator: validatePrice,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Kategori'),
              items: _categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) => setState(() => _category = v),
              validator: (v) => v == null ? 'Pilih kategori' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _condition,
              decoration: const InputDecoration(
                labelText: 'Kondisi (mis. Bekas - Mulus 90%)',
              ),
              validator: (v) => validateRequired(v, 'Kondisi'),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _campusLocation,
              decoration: const InputDecoration(labelText: 'Lokasi COD Kampus'),
              items: _locations
                  .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                  .toList(),
              onChanged: (v) => setState(() => _campusLocation = v),
              validator: (v) => v == null ? 'Pilih lokasi COD' : null,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _submit,
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}