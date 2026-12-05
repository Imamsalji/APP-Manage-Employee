import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/utils/date_utils.dart';

void main() {
  setUpAll(() async {
    await AppDate.initialize();
  });

  group('AppDate', () {
    test('format tanggal memakai pola dd MMM yyyy', () {
      expect(AppDate.format(DateTime(2026, 12, 4)), '04 Des 2026');
    });

    test('format bulan memakai nama bulan Indonesia', () {
      expect(AppDate.formatMonth(DateTime(2026, 12, 4)), 'Desember 2026');
    });
  });
}
