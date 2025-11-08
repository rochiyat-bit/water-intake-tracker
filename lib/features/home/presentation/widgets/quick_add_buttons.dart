import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/water_intake_provider.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/constants/app_constants.dart';

/// Quick add buttons for common water amounts
class QuickAddButtonsWidget extends ConsumerWidget {
  const QuickAddButtonsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Add',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: AppConstants.defaultQuickAddAmounts.map((amount) {
                return QuickAddButton(
                  amount: amount,
                  onPressed: () {
                    ref.read(waterIntakeProvider.notifier).addWaterIntake(
                          amount: amount,
                          drinkType: 'water',
                        );

                    // Show confirmation
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Added ${amount}ml of water'),
                        duration: const Duration(seconds: 2),
                        behavior: SnackBarBehavior.floating,
                        action: SnackBarAction(
                          label: 'Undo',
                          onPressed: () {
                            // TODO: Implement undo functionality
                          },
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
