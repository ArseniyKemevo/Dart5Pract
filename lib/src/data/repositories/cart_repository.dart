import '../database.dart';
import '../../domain/models/cart_item.dart';

class CartRepository {
  final StoreDatabase db;

  CartRepository(this.db);

  void create(CartItem item) {
    final stmt = db.sqlite.prepare(
        'INSERT INTO cart_items (id, user_id, product_id, quantity, added_at) VALUES (?, ?, ?, ?, ?);');
    stmt.execute([
      item.id,
      item.userId,
      item.productId,
      item.quantity,
      item.addedAt.toIso8601String()
    ]);
    stmt.dispose();
  }

  List<CartItem> getAll() {
    final stmt = db.sqlite.prepare('SELECT * FROM cart_items;');
    final result = stmt.select();
    stmt.dispose();
    return result.map((row) => CartItem.fromMap(row)).toList();
  }

  CartItem? getById(String id) {
    final stmt = db.sqlite.prepare('SELECT * FROM cart_items WHERE id = ?;');
    final result = stmt.select([id]);
    stmt.dispose();
    if (result.isEmpty) return null;
    return CartItem.fromMap(result.first);
  }

  void update(CartItem item) {
    final stmt = db.sqlite.prepare(
        'UPDATE cart_items SET user_id = ?, product_id = ?, quantity = ?, added_at = ? WHERE id = ?;');
    stmt.execute([
      item.userId,
      item.productId,
      item.quantity,
      item.addedAt.toIso8601String(),
      item.id
    ]);
    stmt.dispose();
  }

  void delete(String id) {
    final stmt = db.sqlite.prepare('DELETE FROM cart_items WHERE id = ?;');
    stmt.execute([id]);
    stmt.dispose();
  }
}