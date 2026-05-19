import 'package:cli_project_5pract/src/data/database.dart';
import 'package:cli_project_5pract/src/cli/menu.dart';

void main() {
  final db = StoreDatabase.inApp();
  
  try {
    db.sqlite.execute("INSERT OR IGNORE INTO categories (id, title, description) VALUES ('cat_1', 'Общая мебель', 'Базовая категория для всех товаров');");
  } catch (e) {
    print('Ошибка при добавлении дефолтной категории: $e');
  }

  final menu = Menu(db);
  menu.run();

  db.close();
}