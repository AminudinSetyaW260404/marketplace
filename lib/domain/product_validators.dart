String? validatePrice(String? raw) {
  final text = (raw ?? '').replaceAll('.', '').trim();
  if (text.isEmpty) return 'Harga wajib diisi';
  final value = int.tryParse(text);
  if (value == null) return 'Harga harus berupa angka';
  if (value < 100) return 'Harga minimal Rp100';
  if (value > 100000000) return 'Harga maksimal Rp100.000.000';
  return null;
}

String? validateRequired(String? raw, String fieldName) {
  if ((raw ?? '').trim().isEmpty) return '$fieldName wajib diisi';
  return null;
}