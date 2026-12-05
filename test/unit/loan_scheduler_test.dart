import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/features/loan/domain/services/loan_scheduler.dart';

void main() {
  group('LoanScheduler', () {
    const scheduler = LoanScheduler();

    test('mengembalikan cicilan normal bila saldo cukup', () {
      final amount = scheduler.installmentForMonth(
        remainingBalance: 1000000,
        installmentAmount: 200000,
      );
      expect(amount, 200000);
    });

    test('cicilan terakhir memakai sisa saldo bila lebih kecil', () {
      final amount = scheduler.installmentForMonth(
        remainingBalance: 150000,
        installmentAmount: 200000,
      );
      expect(amount, 150000);
    });

    test('tidak pernah negatif saat saldo nol atau negatif', () {
      expect(
        scheduler.installmentForMonth(remainingBalance: 0, installmentAmount: 200000),
        0,
      );
      expect(
        scheduler.installmentForMonth(remainingBalance: -50000, installmentAmount: 200000),
        0,
      );
    });

    test('mengembalikan 0 untuk input tidak valid', () {
      expect(
        scheduler.installmentForMonth(remainingBalance: 100000, installmentAmount: 0),
        0,
      );
      expect(
        scheduler.installmentForMonth(remainingBalance: 100000, installmentAmount: -1),
        0,
      );
    });

    test('membuat jadwal penuh dan cicilan terakhir kecil', () {
      final schedule = scheduler.buildSchedule(
        principal: 1000000,
        installmentAmount: 300000,
        tenorMonths: 6,
        startDate: DateTime(2026, 1, 10),
      );

      expect(schedule.map((e) => e.amount).toList(), [300000, 300000, 300000, 100000]);
      expect(schedule.last.remainingAfter, 0);
      expect(schedule.last.installmentNo, 4);
      expect(schedule.last.dueDate, DateTime(2026, 4, 10));
    });

    test('pelunasan lebih awal: berhenti saat saldo habis meski tenor masih ada', () {
      final schedule = scheduler.buildSchedule(
        principal: 500000,
        installmentAmount: 500000,
        tenorMonths: 12,
        startDate: DateTime(2026, 2, 1),
      );

      expect(schedule, hasLength(1));
      expect(schedule.single.amount, 500000);
      expect(schedule.single.remainingAfter, 0);
    });

    test('jadwal kosong untuk input tidak valid', () {
      expect(
        scheduler.buildSchedule(
          principal: 0,
          installmentAmount: 100000,
          tenorMonths: 3,
          startDate: DateTime(2026, 1, 1),
        ),
        isEmpty,
      );
    });
  });
}
