class Validators {
  static bool isNotEmptyString(String? input) {
    if (input == null) return false;
    return input.trim().isNotEmpty; 
  }

  static bool isPositiveNumber(num? value) {
    if (value == null) return false;
    return value > 0;
  }
}