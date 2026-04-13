import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/bill_model.dart';

class BillCard extends StatelessWidget {
  final Bill bill;
  final ValueChanged<bool?>? onPaidChanged;
  final VoidCallback? onTap;

  const BillCard({
    super.key,
    required this.bill,
    this.onPaidChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    final daysUntilDue = bill.dueDate.difference(DateTime.now()).inDays;
    final isOverdue = daysUntilDue < 0 && !bill.isPaid;
    
    Color statusColor;
    String statusText;
    
    if (bill.isPaid) {
      statusColor = Colors.green;
      statusText = 'Paid';
    } else if (isOverdue) {
      statusColor = colorScheme.error;
      statusText = 'Overdue by ${-daysUntilDue} days';
    } else if (daysUntilDue == 0) {
      statusColor = Colors.orange;
      statusText = 'Due today';
    } else {
      statusColor = Colors.blueGrey;
      statusText = 'Due in $daysUntilDue days';
    }

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: bill.isPaid ? Colors.green : (isOverdue ? colorScheme.error : colorScheme.primary),
                width: 4,
              ),
            ),
          ),
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Icon based on category
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getCategoryIcon(bill.category),
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 16),
              
              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bill.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        decoration: bill.isPaid ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      statusText,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: statusColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('MMM dd, yyyy').format(bill.dueDate),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Amount & Checkbox
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    NumberFormat.currency(symbol: '\$').format(bill.amount),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Transform.scale(
                    scale: 1.2,
                    child: Checkbox(
                      value: bill.isPaid,
                      onChanged: onPaidChanged,
                      activeColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'utilities':
        return Icons.power;
      case 'rent':
        return Icons.home;
      case 'internet':
        return Icons.wifi;
      case 'subscriptions':
        return Icons.subscriptions;
      case 'food':
        return Icons.restaurant;
      case 'insurance':
        return Icons.health_and_safety;
      default:
        return Icons.receipt;
    }
  }
}
