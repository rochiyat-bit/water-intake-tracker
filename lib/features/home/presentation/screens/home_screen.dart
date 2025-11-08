import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/water_intake_provider.dart';
import '../widgets/water_progress_widget.dart';
import '../widgets/quick_add_buttons.dart';
import '../widgets/today_summary_card.dart';
import '../widgets/add_water_dialog.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/app_constants.dart';

/// Home screen - main dashboard
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final waterIntakeState = ref.watch(waterIntakeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Water Intake Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(waterIntakeProvider.notifier).refresh();
            },
          ),
        ],
      ),
      body: waterIntakeState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () async {
                await ref.read(waterIntakeProvider.notifier).refresh();
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Water Progress Widget
                    const WaterProgressWidget(),
                    const SizedBox(height: 24),

                    // Quick Add Buttons
                    const QuickAddButtonsWidget(),
                    const SizedBox(height: 24),

                    // Custom Amount Button
                    ElevatedButton.icon(
                      onPressed: () {
                        _showAddWaterDialog(context, ref);
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Custom Amount'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Today's Summary
                    const TodaySummaryCard(),
                  ],
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showAddWaterDialog(context, ref);
        },
        icon: const Icon(Icons.water_drop),
        label: const Text('Add Water'),
      ),
    );
  }

  void _showAddWaterDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => const AddWaterDialog(),
    );
  }
}
