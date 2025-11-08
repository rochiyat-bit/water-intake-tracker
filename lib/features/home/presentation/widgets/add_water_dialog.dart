import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/water_intake_provider.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/drink_presets.dart';
import '../../../../core/utils/validators.dart';

/// Dialog for adding custom water amount
class AddWaterDialog extends ConsumerStatefulWidget {
  const AddWaterDialog({super.key});

  @override
  ConsumerState<AddWaterDialog> createState() => _AddWaterDialogState();
}

class _AddWaterDialogState extends ConsumerState<AddWaterDialog> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  String _selectedDrinkType = 'water';

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Water'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Amount input
              TextFormField(
                controller: _amountController,
                decoration: const InputDecoration(
                  labelText: 'Amount (ml)',
                  hintText: 'Enter amount in ml',
                  prefixIcon: Icon(Icons.water_drop),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                validator: Validators.validateWaterAmount,
              ),
              const SizedBox(height: 16),

              // Drink type selection
              Text(
                'Drink Type',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: DrinkPresets.defaults.map((preset) {
                  final isSelected = _selectedDrinkType == preset.id;
                  return FilterChip(
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(preset.icon),
                        const SizedBox(width: 4),
                        Text(preset.name),
                      ],
                    ),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedDrinkType = preset.id;
                      });
                    },
                    selectedColor: preset.color.withOpacity(0.3),
                    checkmarkColor: preset.color,
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),

              // Note input (optional)
              TextFormField(
                controller: _noteController,
                decoration: const InputDecoration(
                  labelText: 'Note (optional)',
                  hintText: 'Add a note',
                  prefixIcon: Icon(Icons.note),
                ),
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _addWater,
          child: const Text('Add'),
        ),
      ],
    );
  }

  void _addWater() {
    if (_formKey.currentState!.validate()) {
      final amount = int.parse(_amountController.text);
      final note =
          _noteController.text.isEmpty ? null : _noteController.text;

      ref.read(waterIntakeProvider.notifier).addWaterIntake(
            amount: amount,
            drinkType: _selectedDrinkType,
            note: note,
          );

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Added ${amount}ml of ${_selectedDrinkType}'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}
