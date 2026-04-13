import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:billsnap/models/bill_model.dart';
import 'package:billsnap/services/database_service.dart';
import 'package:billsnap/services/notification_service.dart';

final databaseServiceProvider = Provider((ref) => DatabaseService());

final billListProvider = AsyncNotifierProvider<BillListNotifier, List<Bill>>(() {
  return BillListNotifier();
});

class BillListNotifier extends AsyncNotifier<List<Bill>> {
  @override
  Future<List<Bill>> build() async {
    // TEMPORARY: Mock data for UI testing in Phase 3
    final mockBills = [
      Bill(id: '1', userId: 'temp', name: 'Electricity', amount: 85.50, dueDate: DateTime.now().add(const Duration(days: 3)), category: 'Utilities'),
      Bill(id: '2', userId: 'temp', name: 'Internet', amount: 60.00, dueDate: DateTime.now().subtract(const Duration(days: 1)), category: 'Internet'),
      Bill(id: '3', userId: 'temp', name: 'Netflix', amount: 15.99, dueDate: DateTime.now(), category: 'Subscriptions'),
      Bill(id: '4', userId: 'temp', name: 'Rent', amount: 1500.00, dueDate: DateTime.now().add(const Duration(days: 10)), category: 'Rent', isPaid: true),
    ];
    
    try {
      final dbBills = await ref.read(databaseServiceProvider).fetchBills();
      if (dbBills.isNotEmpty) return dbBills;
      return mockBills; // Show mocks if DB is empty/fails
    } catch (e) {
      return mockBills; // Default to mocks if not connected
    }
  }

  Future<void> addBill(Bill bill) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(databaseServiceProvider).addBill(bill);
      NotificationService().scheduleBillReminder(bill);
      return ref.read(databaseServiceProvider).fetchBills();
    });
  }

  Future<void> togglePaidStatus(Bill bill) async {
    state = await AsyncValue.guard(() async {
      await ref.read(databaseServiceProvider).markAsPaid(bill.id!, !bill.isPaid);
      
      if (!bill.isPaid) {
        NotificationService().cancelReminder(bill.id!);
      } else {
        NotificationService().scheduleBillReminder(bill);
      }

      final currentBills = state.value ?? [];
      return currentBills.map((b) {
        if (b.id == bill.id) {
          return b.copyWith(isPaid: !bill.isPaid);
        }
        return b;
      }).toList();
    });
  }

  Future<void> deleteBill(String id) async {
    state = await AsyncValue.guard(() async {
      await ref.read(databaseServiceProvider).deleteBill(id);
      NotificationService().cancelReminder(id);
      final currentBills = state.value ?? [];
      return currentBills.where((b) => b.id != id).toList();
    });
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => ref.read(databaseServiceProvider).fetchBills());
  }
}
