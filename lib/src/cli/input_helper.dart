import 'dart:io';
import '../domain/validators/validators.dart';

class InputHelper {
  static String askString(String prompt) {
    while (true) {
      stdout.write('$prompt: ');
      String? input = stdin.readLineSync();
      if (Validators.isNotEmptyString(input)) {
        return input!.trim();
      }
      print('Ошибка: строка не может быть пустой. Попробуйте снова.');
    }
  }

  static double askPositiveDouble(String prompt) {
    while (true) {
      stdout.write('$prompt: ');
      String? input = stdin.readLineSync();
      double? value = double.tryParse(input ?? '');
      if (Validators.isPositiveNumber(value)) {
        return value!;
      }
      print('Ошибка: введите корректное число больше 0.');
    }
  }

  static int askPositiveInt(String prompt) {
    while (true) {
      stdout.write('$prompt: ');
      String? input = stdin.readLineSync();
      int? value = int.tryParse(input ?? '');
      if (Validators.isPositiveNumber(value)) {
        return value!;
      }
      print('Ошибка: введите целое положительное число.');
    }
  }
}