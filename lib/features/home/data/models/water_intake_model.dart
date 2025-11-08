import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/water_intake.dart';

part 'water_intake_model.g.dart';

/// Water intake data model for Hive database
@HiveType(typeId: 0)
class WaterIntakeModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime date;

  @HiveField(2)
  final int amount; // in ml

  @HiveField(3)
  final String drinkType;

  @HiveField(4)
  final String? drinkTypeColor;

  @HiveField(5)
  final String? drinkTypeIcon;

  @HiveField(6)
  final String? note;

  @HiveField(7)
  final DateTime timestamp;

  @HiveField(8)
  final DateTime createdAt;

  @HiveField(9)
  final DateTime updatedAt;

  @HiveField(10)
  final bool isDeleted;

  const WaterIntakeModel({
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

  /// Convert to domain entity
  WaterIntake toEntity() {
    return WaterIntake(
      id: id,
      date: date,
      amount: amount,
      drinkType: drinkType,
      drinkTypeColor: drinkTypeColor,
      drinkTypeIcon: drinkTypeIcon,
      note: note,
      timestamp: timestamp,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isDeleted: isDeleted,
    );
  }

  /// Create from domain entity
  factory WaterIntakeModel.fromEntity(WaterIntake entity) {
    return WaterIntakeModel(
      id: entity.id,
      date: entity.date,
      amount: entity.amount,
      drinkType: entity.drinkType,
      drinkTypeColor: entity.drinkTypeColor,
      drinkTypeIcon: entity.drinkTypeIcon,
      note: entity.note,
      timestamp: entity.timestamp,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isDeleted: entity.isDeleted,
    );
  }

  /// Create from JSON
  factory WaterIntakeModel.fromJson(Map<String, dynamic> json) {
    return WaterIntakeModel(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      amount: json['amount'] as int,
      drinkType: json['drinkType'] as String,
      drinkTypeColor: json['drinkTypeColor'] as String?,
      drinkTypeIcon: json['drinkTypeIcon'] as String?,
      note: json['note'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool? ?? false,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'amount': amount,
      'drinkType': drinkType,
      'drinkTypeColor': drinkTypeColor,
      'drinkTypeIcon': drinkTypeIcon,
      'note': note,
      'timestamp': timestamp.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isDeleted': isDeleted,
    };
  }

  /// Copy with method
  WaterIntakeModel copyWith({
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
    return WaterIntakeModel(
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
