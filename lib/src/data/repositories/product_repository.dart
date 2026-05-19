import '../database.dart';
import '../../domain/models/product.dart';

class ProductRepository {
  final StoreDatabase db;

  ProductRepository(this.db);

  void create(Product product) {
    final stmt = db.sqlite.prepare(
        'INSERT INTO products (id, category_id, title, description, price, stock_quantity) VALUES (?, ?, ?, ?, ?, ?);');
    
    stmt.execute([
      product.id,
      product.categoryId,
      product.title,
      product.description,
      product.price,
      product.stockQuantity
    ]);
    stmt.dispose();
  }

  List<Product> getAll() {
    final stmt = db.sqlite.prepare('SELECT * FROM products;');
    final result = stmt.select();
    stmt.dispose();
    
    // Превращаем сырые данные (Map) из БД в список объектов Product
    return result.map((row) => Product.fromMap(row)).toList();
  }

  Product? getById(String id) {
    final stmt = db.sqlite.prepare('SELECT * FROM products WHERE id = ?;');
    final result = stmt.select([id]);
    stmt.dispose();

    if (result.isEmpty) return null;
    return Product.fromMap(result.first);
  }

  void update(Product product) {
    final stmt = db.sqlite.prepare(
        'UPDATE products SET category_id = ?, title = ?, description = ?, price = ?, stock_quantity = ? WHERE id = ?;');
    
    stmt.execute([
      product.categoryId,
      product.title,
      product.description,
      product.price,
      product.stockQuantity,
      product.id
    ]);
    stmt.dispose();
  }

  void delete(String id) {
    final stmt = db.sqlite.prepare('DELETE FROM products WHERE id = ?;');
    stmt.execute([id]);
    stmt.dispose();
  }
}