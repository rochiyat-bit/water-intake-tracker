/// Input validation utilities
class Validators {
  Validators._();

  /// Validate water amount (in ml)
  static String? validateWaterAmount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an amount';
    }

    final amount = int.tryParse(value);
    if (amount == null) {
      return 'Please enter a valid number';
    }

    if (amount <= 0) {
      return 'Amount must be greater than 0';
    }

    if (amount > 5000) {
      return 'Amount cannot exceed 5000ml';
    }

    return null;
  }

  /// Validate daily goal (in ml)
  static String? validateDailyGoal(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a daily goal';
    }

    final amount = int.tryParse(value);
    if (amount == null) {
      return 'Please enter a valid number';
    }

    if (amount < 500) {
      return 'Daily goal should be at least 500ml';
    }

    if (amount > 10000) {
      return 'Daily goal cannot exceed 10000ml';
    }

    return null;
  }

  /// Validate weight (in kg)
  static String? validateWeight(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your weight';
    }

    final weight = double.tryParse(value);
    if (weight == null) {
      return 'Please enter a valid number';
    }

    if (weight < 20) {
      return 'Weight should be at least 20kg';
    }

    if (weight > 300) {
      return 'Weight cannot exceed 300kg';
    }

    return null;
  }

  /// Validate height (in cm)
  static String? validateHeight(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Height is optional
    }

    final height = double.tryParse(value);
    if (height == null) {
      return 'Please enter a valid number';
    }

    if (height < 50) {
      return 'Height should be at least 50cm';
    }

    if (height > 300) {
      return 'Height cannot exceed 300cm';
    }

    return null;
  }

  /// Validate age
  static String? validateAge(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your age';
    }

    final age = int.tryParse(value);
    if (age == null) {
      return 'Please enter a valid number';
    }

    if (age < 1) {
      return 'Age should be at least 1';
    }

    if (age > 150) {
      return 'Age cannot exceed 150';
    }

    return null;
  }

  /// Validate reminder interval (in minutes)
  static String? validateReminderInterval(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a reminder interval';
    }

    final interval = int.tryParse(value);
    if (interval == null) {
      return 'Please enter a valid number';
    }

    if (interval < 15) {
      return 'Interval should be at least 15 minutes';
    }

    if (interval > 480) {
      return 'Interval cannot exceed 480 minutes (8 hours)';
    }

    return null;
  }

  /// Validate time format (HH:mm)
  static String? validateTimeFormat(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a time';
    }

    final timeRegex = RegExp(r'^([01]?[0-9]|2[0-3]):[0-5][0-9]$');
    if (!timeRegex.hasMatch(value)) {
      return 'Please enter a valid time (HH:mm)';
    }

    return null;
  }

  /// Validate not empty
  static String? validateNotEmpty(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }
    return null;
  }

  /// Validate text length
  static String? validateLength(
    String? value,
    int minLength,
    int maxLength,
    String fieldName,
  ) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }

    if (value.length < minLength) {
      return '$fieldName should be at least $minLength characters';
    }

    if (value.length > maxLength) {
      return '$fieldName cannot exceed $maxLength characters';
    }

    return null;
  }

  /// Validate positive number
  static String? validatePositiveNumber(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }

    final number = double.tryParse(value);
    if (number == null) {
      return 'Please enter a valid number';
    }

    if (number <= 0) {
      return '$fieldName must be greater than 0';
    }

    return null;
  }

  /// Validate number range
  static String? validateNumberRange(
    String? value,
    double min,
    double max,
    String fieldName,
  ) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }

    final number = double.tryParse(value);
    if (number == null) {
      return 'Please enter a valid number';
    }

    if (number < min) {
      return '$fieldName should be at least $min';
    }

    if (number > max) {
      return '$fieldName cannot exceed $max';
    }

    return null;
  }

  /// Validate integer range
  static String? validateIntRange(
    String? value,
    int min,
    int max,
    String fieldName,
  ) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }

    final number = int.tryParse(value);
    if (number == null) {
      return 'Please enter a valid whole number';
    }

    if (number < min) {
      return '$fieldName should be at least $min';
    }

    if (number > max) {
      return '$fieldName cannot exceed $max';
    }

    return null;
  }
}
