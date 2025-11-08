import 'package:equatable/equatable.dart';

/// Water intake domain entity
class WaterIntake extends Equatable {
  final String id;
  final DateTime date;
  final int amount; // in ml
  final String drinkType;
  final String? drinkTypeColor;
  final String? drinkTypeIcon;
  final String? note;
  final DateTime timestamp;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;

  const WaterIntake({
    required this.id,
    required this.date,
    required this.amount,
    required this.drinkType,
    this.drinkTypeColor,
    this.drinkTypeIcon,
    this.note,
    required this.timestamp,
    required this.createdAt,
    required this.updatedAt,
    this.isDeleted = false,
  });

  /// Copy with method
  WaterIntake copyWith({
    String? id,
    DateTime? date,
    int? amount,
    String? drinkType,
    String? drinkTypeColor,
    String? drinkTypeIcon,
    String? note,
    DateTime? timestamp,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
  }) {
    return WaterIntake(
      id: id ?? this.id,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      drinkType: drinkType ?? this.drinkType,
      drinkTypeColor: drinkTypeColor ?? this.drinkTypeColor,
      drinkTypeIcon: drinkTypeIcon ?? this.drinkTypeIcon,
      note: note ?? this.note,
      timestamp: timestamp ?? this.timestamp,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  List<Object?> get props => [
        id,
        date,
        amount,
        drinkType,
        drinkTypeColor,
        drinkTypeIcon,
        note,
        timestamp,
        createdAt,
        updatedAt,
        isDeleted,
      ];
}
