import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/bill_provider.dart';
import '../widgets/bill_card.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ArchiveScreen extends ConsumerWidget {
  const ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final billsAsyncValue = ref.watch(billListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Archive'),
      ),
      body: billsAsyncValue.when(
        data: (bills) {
          // Filter ONLY the bills that have been marked as paid
          final archivedBills = bills.where((b) => b.isPaid).toList();

          if (archivedBills.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 80,
                    color: theme.colorScheme.primary.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No archived bills',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: theme.colorScheme.onBackground.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Paid bills will appear here.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onBackground.withOpacity(0.5),
                    ),
                  ),
                ],
              ),
            );
          }

          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    '${archivedBills.length} Completed Bills',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onBackground.withOpacity(0.6),
                    ),
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final bill = archivedBills[index];
                    return BillCard(
                      bill: bill,
                      onPaidChanged: (value) {
                        // Allow unchecking to send it back to the home screen
                        if (value != null) {
                          ref.read(billListProvider.notifier).togglePaidStatus(bill);
                          // ScaffoldMessenger.of(context).showSnackBar(
                          //   const SnackBar(content: Text('Bill moved back to Home Screen')),
                          // );
                        }
                      },
                    ).animate(delay: (index * 50).ms).fade(duration: 400.ms).slideX(begin: 0.1, duration: 400.ms, curve: Curves.easeOut);
                  },
                  childCount: archivedBills.length,
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }
}
