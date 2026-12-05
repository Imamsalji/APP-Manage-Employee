import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/utils/money.dart';

void main() {
  group('Money.percentBp', () {
    test('basis poin nol menghasilkan nol', () {
      expect(Money.percentBp(1000000, 0), 0);
    });

    test('10% dari Rp 1.000.000 adalah Rp 100.000', () {
      // 1.000.000 * 1.000 bp = 1.000.000.000; / 10.000 = 100.000
      expect(Money.percentBp(1000000, 1000), 100000);
    });

    test('0,24% dari Rp 10.000.000 adalah Rp 24.000', () {
      // 10.000.000 * 24 bp = 240.000.000; / 10.000 = 24.000
      expect(Money.percentBp(10000000, 24), 24000);
    });

    test('pembulatan half-up: 15,5 dibulatkan ke atas menjadi 16', () {
      // 1.550 * 100 bp = 155.000; + 5.000 = 160.000; / 10.000 = 16
      expect(Money.percentBp(1550, 100), 16);
    });

    test('pembulatan ke bawah: 15,49 menjadi 15', () {
      // 1.549 * 100 bp = 154.900; + 5.000 = 159.900; / 10.000 = 15
      expect(Money.percentBp(1549, 100), 15);
    });

    test('nilai besar tetap akurat tanpa overflow', () {
      // 1.000.000.000 * 250 bp = 250.000.000.000; / 10.000 = 25.000.000
      expect(Money.percentBp(1000000000, 250), 25000000);
    });
  });

  group('Money.format', () {
    test('nol diformat sebagai Rp 0', () {
      expect(Money.format(0), 'Rp 0');
    });

    test('tanpa pemisah ribuan untuk nilai di bawah seribu', () {
      expect(Money.format(999), 'Rp 999');
    });

    test('memakai pemisah ribuan titik', () {
      expect(Money.format(1500000), 'Rp 1.500.000');
    });

    test('nilai miliaran diformat lengkap', () {
      expect(Money.format(1000000000), 'Rp 1.000.000.000');
    });
  });
}
