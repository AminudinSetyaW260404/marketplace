import 'package:flutter_test/flutter_test.dart';
import 'package:marketplace_mahasiswa/domain/product_validators.dart';

void main() {
  group('FR-01 validatePrice', () {
    test('menolak kosong', () {
      expect(validatePrice(''), equals('Harga wajib diisi'));
    });

    test('batas bawah Rp100', () {
      expect(validatePrice('99'), equals('Harga minimal Rp100'));
      expect(validatePrice('100'), isNull);
    });

    test('batas atas Rp100.000.000', () {
      expect(validatePrice('100000000'), isNull);
      expect(validatePrice('100000001'), equals('Harga maksimal Rp100.000.000'));
    });
  });
}