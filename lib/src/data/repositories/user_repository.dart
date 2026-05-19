import '../database.dart';
import '../../domain/models/user.dart';

class UserRepository {
  final StoreDatabase db;

  UserRepository(this.db);

  void create(User user) {
    final stmt = db.sqlite.prepare(
        'INSERT INTO users (id, role_id, name, email, phone) VALUES (?, ?, ?, ?, ?);');
    stmt.execute([user.id, user.roleId, user.name, user.email, user.phone]);
    stmt.dispose();
  }

  List<User> getAll() {
    final stmt = db.sqlite.prepare('SELECT * FROM users;');
    final result = stmt.select();
    stmt.dispose();
    return result.map((row) => User.fromMap(row)).toList();
  }

  User? getById(String id) {
    final stmt = db.sqlite.prepare('SELECT * FROM users WHERE id = ?;');
    final result = stmt.select([id]);
    stmt.dispose();
    if (result.isEmpty) return null;
    return User.fromMap(result.first);
  }

  void update(User user) {
    final stmt = db.sqlite.prepare(
        'UPDATE users SET role_id = ?, name = ?, email = ?, phone = ? WHERE id = ?;');
    stmt.execute([user.roleId, user.name, user.email, user.phone, user.id]);
    stmt.dispose();
  }

  void delete(String id) {
    final stmt = db.sqlite.prepare('DELETE FROM users WHERE id = ?;');
    stmt.execute([id]);
    stmt.dispose();
  }
}