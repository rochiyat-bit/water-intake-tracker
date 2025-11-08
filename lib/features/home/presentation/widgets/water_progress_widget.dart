import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/water_intake_provider.dart';
import '../../../../core/widgets/progress_ring.dart';
import '../../../../core/constants/colors.dart';

/// Water progress widget showing today's intake
class WaterProgressWidget extends ConsumerWidget {
  const WaterProgressWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final waterIntakeState = ref.watch(waterIntakeProvider);

    final totalIntake = waterIntakeState.totalIntakeToday;
    final goalAmount = waterIntakeState.todayGoal?.goalAmount ?? 2000;
    final progress = waterIntakeState.progressPercentage / 100;
    final isGoalAchieved = waterIntakeState.isGoalAchieved;
    final remaining = waterIntakeState.remainingAmount;

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Progress Ring
            ProgressRing(
              progress: progress.clamp(0.0, 1.0),
              size: 220,
              strokeWidth: 16,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${totalIntake}ml',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          color: AppColors.primaryWaterBlue,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    'of ${goalAmount}ml',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.grey600,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${waterIntakeState.progressPercentage.toStringAsFixed(0)}%',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.primaryWaterBlue,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Status Message
            if (isGoalAchieved)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.successGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.celebration,
                      color: AppColors.successGreen,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Goal Achieved! 🎉',
                      style:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppColors.successGreen,
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                  ],
                ),
              )
            else
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primaryWaterBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${remaining}ml to go!',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primaryWaterBlue,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
