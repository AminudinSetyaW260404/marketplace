import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marketplace_mahasiswa/views/tambah_product_page.dart';

void main() {
  testWidgets('FR-01 menampilkan galat saat form disubmit kosong',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: TambahProductPage(),
      ),
    );

    await tester.tap(find.text('Simpan'));
    await tester.pump();

    expect(find.text('Nama produk wajib diisi'), findsOneWidget);
    expect(find.text('Harga wajib diisi'), findsOneWidget);
  });
}