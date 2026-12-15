import 'package:flutter_test/flutter_test.dart';
import 'package:katalog_wisata_banyuwangi/views/widgets/price_format.dart';

void main() {
  test('formatRupiah memberi pemisah ribuan dan "Gratis" untuk 0', () {
    expect(formatRupiah(0), 'Gratis');
    expect(formatRupiah(500), 'Rp 500');
    expect(formatRupiah(15000), 'Rp 15.000');
    expect(formatRupiah(1000000), 'Rp 1.000.000');
  });
}
