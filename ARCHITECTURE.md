# 🏗️ Architecture Documentation

## Table of Contents
- [Overview](#overview)
- [Clean Architecture](#clean-architecture)
- [Layer Breakdown](#layer-breakdown)
- [State Management](#state-management)
- [Data Flow](#data-flow)
- [Database Schema](#database-schema)
- [Design Patterns](#design-patterns)

## Overview

The Water Intake Tracker application follows **Clean Architecture** principles combined with **MVVM (Model-View-ViewModel)** pattern. This architecture ensures:

- ✅ **Separation of Concerns**: Each layer has a single responsibility
- ✅ **Testability**: Easy to test each layer independently
- ✅ **Maintainability**: Changes in one layer don't affect others
- ✅ **Scalability**: Easy to add new features
- ✅ **Reusability**: Domain logic can be reused across platforms

## Clean Architecture

### Architecture Layers

```
┌──────────────────────────────────────────────────────────┐
│                   PRESENTATION LAYER                      │
│  ┌────────────────────────────────────────────────────┐  │
│  │              UI (Widgets & Screens)                 │  │
│  │  • HomeScreen, StatisticsScreen, etc.              │  │
│  │  • Widgets: ProgressRing, WaterWave, etc.          │  │
│  └────────────────────────────────────────────────────┘  │
│                          ↕                                │
│  ┌────────────────────────────────────────────────────┐  │
│  │         State Management (Riverpod)                 │  │
│  │  • StateNotifiers (WaterIntakeNotifier, etc.)      │  │
│  │  • Providers (waterIntakeProvider, etc.)           │  │
│  └────────────────────────────────────────────────────┘  │
└──────────────────────────────────────────────────────────┘
                          ↕
┌──────────────────────────────────────────────────────────┐
│                    DOMAIN LAYER                           │
│  ┌────────────────────────────────────────────────────┐  │
│  │         Entities (Pure Business Objects)            │  │
│  │  • WaterIntake, DailyGoal, Achievement, etc.       │  │
│  │  • No dependencies on frameworks                   │  │
│  └────────────────────────────────────────────────────┘  │
│                          ↕                                │
│  ┌────────────────────────────────────────────────────┐  │
│  │        Repository Interfaces (Contracts)            │  │
│  │  • WaterRepository, SettingsRepository, etc.       │  │
│  │  • Define what operations are available            │  │
│  └────────────────────────────────────────────────────┘  │
└──────────────────────────────────────────────────────────┘
                          ↕
┌──────────────────────────────────────────────────────────┐
│                     DATA LAYER                            │
│  ┌────────────────────────────────────────────────────┐  │
│  │      Repository Implementations                     │  │
│  │  • WaterRepositoryImpl, etc.                       │  │
│  │  • Implements domain interfaces                    │  │
│  └────────────────────────────────────────────────────┘  │
│                          ↕                                │
│  ┌────────────────────────────────────────────────────┐  │
│  │           Data Sources                              │  │
│  │  • WaterLocalDataSource (Hive operations)          │  │
│  │  • Future: RemoteDataSource (API calls)            │  │
│  └────────────────────────────────────────────────────┘  │
│                          ↕                                │
│  ┌────────────────────────────────────────────────────┐  │
│  │       Models (Data Transfer Objects)                │  │
│  │  • WaterIntakeModel, DailyGoalModel, etc.          │  │
│  │  • Hive annotations for persistence                │  │
│  └────────────────────────────────────────────────────┘  │
└──────────────────────────────────────────────────────────┘
                          ↕
                  ┌───────────────┐
                  │  Hive Database │
                  └───────────────┘
```

## Layer Breakdown

### 1. Presentation Layer

**Responsibility**: Handle UI and user interactions

**Components**:
- **Screens**: Full-page views (HomeScreen, StatisticsScreen, etc.)
- **Widgets**: Reusable UI components (ProgressRing, QuickAddButton, etc.)
- **Providers**: Riverpod state management
- **State Notifiers**: Business logic for UI

**Example**:
```dart
// Screen
class HomeScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final waterIntakeState = ref.watch(waterIntakeProvider);
    // Build UI based on state
  }
}

// State Notifier
class WaterIntakeNotifier extends StateNotifier<WaterIntakeState> {
  Future<void> addWaterIntake({required int amount}) async {
    // Business logic for adding water
  }
}
```

**Dependencies**: Domain layer (entities, repositories)

### 2. Domain Layer

**Responsibility**: Core business logic and rules

**Components**:
- **Entities**: Pure Dart objects representing business concepts
- **Repository Interfaces**: Contracts for data operations

**Example**:
```dart
// Entity
class WaterIntake extends Equatable {
  final String id;
  final DateTime date;
  final int amount;
  // No dependencies on frameworks or external libraries
}

// Repository Interface
abstract class WaterRepository {
  Future<void> addWaterIntake(WaterIntake intake);
  Future<List<WaterIntake>> getWaterIntakesForDate(DateTime date);
}
```

**Dependencies**: None (pure Dart)

### 3. Data Layer

**Responsibility**: Data persistence and retrieval

**Components**:
- **Repository Implementations**: Concrete implementations of domain interfaces
- **Data Sources**: Hive operations, future API calls
- **Models**: DTOs with serialization logic

**Example**:
```dart
// Repository Implementation
class WaterRepositoryImpl implements WaterRepository {
  final WaterLocalDataSource _localDataSource;

  @override
  Future<void> addWaterIntake(WaterIntake intake) async {
    final model = WaterIntakeModel.fromEntity(intake);
    await _localDataSource.addWaterIntake(model);
  }
}

// Data Source
class WaterLocalDataSource {
  late Box<WaterIntakeModel> _waterIntakeBox;

  Future<void> addWaterIntake(WaterIntakeModel intake) async {
    await _waterIntakeBox.put(intake.id, intake);
  }
}

// Model
@HiveType(typeId: 0)
class WaterIntakeModel {
  @HiveField(0)
  final String id;
  // Includes toEntity() and fromEntity() methods
}
```

**Dependencies**: Domain layer, Hive package

## State Management

### Riverpod Architecture

```
┌────────────────────────────────────────────┐
│           UI Widget (Consumer)              │
│  Watches: waterIntakeProvider              │
└───────────────┬────────────────────────────┘
                ↓ reads state
┌────────────────────────────────────────────┐
│      StateNotifierProvider                  │
│  waterIntakeProvider                        │
└───────────────┬────────────────────────────┘
                ↓ provides
┌────────────────────────────────────────────┐
│      WaterIntakeNotifier                    │
│  • Manages WaterIntakeState                │
│  • Contains business logic                 │
└───────────────┬────────────────────────────┘
                ↓ uses
┌────────────────────────────────────────────┐
│      WaterRepository                        │
│  • Data operations                          │
└────────────────────────────────────────────┘
```

### State Flow

1. **User Interaction** → Widget calls notifier method
2. **Notifier** → Executes business logic, calls repository
3. **Repository** → Performs data operation
4. **Notifier** → Updates state
5. **Provider** → Notifies listeners
6. **Widget** → Rebuilds with new state

## Data Flow

### Adding Water Intake Example

```
User taps "Add 250ml"
       ↓
QuickAddButton.onPressed()
       ↓
ref.read(waterIntakeProvider.notifier).addWaterIntake(amount: 250)
       ↓
WaterIntakeNotifier.addWaterIntake()
  • Creates WaterIntake entity
  • Calls repository.addWaterIntake()
       ↓
WaterRepositoryImpl.addWaterIntake()
  • Converts entity to model
  • Calls dataSource.addWaterIntake()
       ↓
WaterLocalDataSource.addWaterIntake()
  • Saves to Hive box
       ↓
WaterIntakeNotifier updates state
       ↓
Provider notifies listeners
       ↓
HomeScreen rebuilds with new data
```

## Database Schema

### Hive Boxes

#### 1. Water Intakes Box
```dart
Box<WaterIntakeModel>: 'water_intakes'

Key: String (UUID)
Value: WaterIntakeModel {
  id: String
  date: DateTime
  amount: int (ml)
  drinkType: String
  drinkTypeColor: String
  drinkTypeIcon: String
  note: String?
  timestamp: DateTime
  createdAt: DateTime
  updatedAt: DateTime
  isDeleted: bool
}
```

#### 2. Daily Goals Box
```dart
Box<DailyGoalModel>: 'daily_goals'

Key: String (YYYY-MM-DD)
Value: DailyGoalModel {
  id: String
  date: DateTime
  goalAmount: int (ml)
  actualAmount: int (ml)
  achievementPercentage: double
  isAchieved: bool
  drinkCount: int
  updatedAt: DateTime
}
```

#### 3. User Settings Box
```dart
Box<UserSettingsModel>: 'user_settings'

Key: 'user_settings'
Value: UserSettingsModel {
  dailyGoal: int
  unit: String
  weight: double
  height: double?
  age: int
  gender: String
  activityLevel: String
  wakeUpTime: String
  sleepTime: String
  reminderEnabled: bool
  reminderInterval: int
  reminderTimes: List<String>
  quietHoursStart: String?
  quietHoursEnd: String?
  themeMode: String
  selectedCupSizes: List<int>
  notificationSound: String
  firstDayOfWeek: int
  language: String
}
```

#### 4. Achievements Box
```dart
Box<AchievementModel>: 'achievements'

Key: String (achievement ID)
Value: AchievementModel {
  id: String
  name: String
  description: String
  iconName: String
  unlockedAt: DateTime?
  isUnlocked: bool
  progress: int
  target: int
  category: String
}
```

## Design Patterns

### 1. Repository Pattern
**Purpose**: Abstract data layer from business logic

**Implementation**:
```dart
// Interface (Domain Layer)
abstract class WaterRepository {
  Future<void> addWaterIntake(WaterIntake intake);
}

// Implementation (Data Layer)
class WaterRepositoryImpl implements WaterRepository {
  // Concrete implementation using data sources
}
```

**Benefits**:
- Easy to swap data sources (Hive → API)
- Testable with mock repositories
- Clean separation of concerns

### 2. Dependency Injection
**Purpose**: Provide dependencies from outside

**Implementation** (using Riverpod):
```dart
// Provider for data source
final waterLocalDataSourceProvider = Provider((ref) {
  final dataSource = WaterLocalDataSource();
  dataSource.initialize();
  return dataSource;
});

// Provider for repository
final waterRepositoryProvider = Provider((ref) {
  final dataSource = ref.watch(waterLocalDataSourceProvider);
  return WaterRepositoryImpl(dataSource);
});

// Provider for notifier
final waterIntakeProvider = StateNotifierProvider((ref) {
  final repository = ref.watch(waterRepositoryProvider);
  return WaterIntakeNotifier(repository);
});
```

### 3. State Pattern
**Purpose**: Manage application state

**Implementation**:
```dart
class WaterIntakeState {
  final List<WaterIntake> todayIntakes;
  final DailyGoal? todayGoal;
  final bool isLoading;
  final String? error;

  // Derived state
  int get totalIntakeToday => todayIntakes.fold(0, (sum, intake) => sum + intake.amount);
  double get progressPercentage => (totalIntakeToday / todayGoal!.goalAmount) * 100;
}
```

### 4. Factory Pattern
**Purpose**: Create objects

**Implementation**:
```dart
class WaterIntakeModel {
  factory WaterIntakeModel.fromEntity(WaterIntake entity) {
    return WaterIntakeModel(
      id: entity.id,
      date: entity.date,
      // ...
    );
  }

  WaterIntake toEntity() {
    return WaterIntake(
      id: id,
      date: date,
      // ...
    );
  }
}
```

## Benefits of This Architecture

### 1. Testability
- Each layer can be tested independently
- Easy to mock dependencies
- Repository interfaces enable test doubles

### 2. Maintainability
- Changes in UI don't affect business logic
- Changes in data sources don't affect domain
- Clear file organization

### 3. Scalability
- Easy to add new features
- Can add new data sources (API, Firebase, etc.)
- Can add new UI platforms (Web, Desktop)

### 4. Reusability
- Domain logic is platform-independent
- Can reuse repositories across features
- Widgets are composable

## Future Enhancements

### Cloud Sync
```
Add RemoteDataSource
      ↓
Modify RepositoryImpl to sync with API
      ↓
No changes needed in Domain or Presentation
```

### Multi-platform Support
```
Share Domain and Data layers
      ↓
Create platform-specific Presentation layer
      ↓
Web/Desktop apps reuse business logic
```

---

This architecture ensures the application is:
- **Robust**: Well-tested and error-resistant
- **Maintainable**: Easy to update and modify
- **Scalable**: Ready for future growth
- **Professional**: Follows industry best practices
