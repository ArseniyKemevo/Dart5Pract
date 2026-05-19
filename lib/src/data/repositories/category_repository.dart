import '../database.dart';
import '../../domain/models/category.dart';

class CategoryRepository {
  final StoreDatabase db;

  CategoryRepository(this.db);

  void create(Category category) {
    final stmt = db.sqlite.prepare(
        'INSERT INTO categories (id, title, description) VALUES (?, ?, ?);');
    stmt.execute([category.id, category.title, category.description]);
    stmt.dispose();
  }

  List<Category> getAll() {
    final stmt = db.sqlite.prepare('SELECT * FROM categories;');
    final result = stmt.select();
    stmt.dispose();
    return result.map((row) => Category.fromMap(row)).toList();
  }

  Category? getById(String id) {
    final stmt = db.sqlite.prepare('SELECT * FROM categories WHERE id = ?;');
    final result = stmt.select([id]);
    stmt.dispose();
    if (result.isEmpty) return null;
    return Category.fromMap(result.first);
  }

  void update(Category category) {
    final stmt = db.sqlite.prepare(
        'UPDATE categories SET title = ?, description = ? WHERE id = ?;');
    stmt.execute([category.title, category.description, category.id]);
    stmt.dispose();
  }

  void delete(String id) {
    final stmt = db.sqlite.prepare('DELETE FROM categories WHERE id = ?;');
    stmt.execute([id]);
    stmt.dispose();
  }
}