import 'dart:io';
import '../data/database.dart';
import '../data/repositories/product_repository.dart';
import '../domain/models/product.dart';
import 'input_helper.dart';

class Menu {
  final StoreDatabase db;
  late final ProductRepository productRepo;

  Menu(this.db) {
    productRepo = ProductRepository(db);
  }

  void run() {
    while (true) {
      print('\n--- Магазин Деревянной Мебели ---');
      print('1. Добавить новый товар');
      print('2. Показать всё из БД (Каталог товаров)');
      print('3. Удалить товар');
      print('0. Выход');
      stdout.write('Выберите действие: ');

      final choice = stdin.readLineSync()?.trim();

      switch (choice) {
        case '1':
          _addProduct();
          break;
        case '2':
          _showAllProducts();
          break;
        case '3':
          _deleteProduct();
          break;
        case '0':
          print('Завершение работы программы...');
          return; 
        default:
          print('Неверный ввод. Выберите пункт меню от 0 до 3.');
      }
    }
  }

  void _addProduct() {
    print('\n-- Добавление товара --');
    final id = InputHelper.askString('Введите уникальный ID товара');
    
    final categoryId = 'cat_1'; 

    final title = InputHelper.askString('Введите название товара (например, Стол дубовый)');
    final desc = InputHelper.askString('Введите описание');
    final price = InputHelper.askPositiveDouble('Введите цену');
    final stock = InputHelper.askPositiveInt('Введите количество на складе');
    
    final product = Product(
      id: id,
      categoryId: categoryId,
      title: title,
      description: desc,
      price: price,
      stockQuantity: stock,
    );

    try {
      productRepo.create(product);
      print('Товар успешно добавлен!\n');
    } catch (e) {
      print('Ошибка при добавлении в БД: $e\n');
    }
  }

  void _showAllProducts() {
    print('\n-- Все товары в БД --');
    final products = productRepo.getAll();
    if (products.isEmpty) {
      print('Каталог пуст.\n');
      return;
    }
    
    for (var p in products) {
      print(p.toString());
    }
  }

  void _deleteProduct() {
    while (true) {
      final id = InputHelper.askString('Введите ID товара для удаления (или 0 для отмены)');
      
      if (id == '0') {
        print('Удаление отменено.\n');
        return;
      }

      final product = productRepo.getById(id);

      if (product != null) {
        productRepo.delete(id);
        print('Товар "${product.title}" (ID: $id) успешно удален из базы данных.\n');
        break;
      } else {
        print('Ошибка: Товар с ID "$id" не найден в базе данных. Попробуйте еще раз.');
      }
    }
  }
}