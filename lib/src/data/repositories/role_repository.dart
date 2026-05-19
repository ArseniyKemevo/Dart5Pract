import '../database.dart';
import '../../domain/models/role.dart';

class RoleRepository {
  final StoreDatabase db;

  RoleRepository(this.db);

  void create(Role role) {
    final stmt = db.sqlite.prepare('INSERT INTO roles (id, name) VALUES (?, ?);');
    stmt.execute([role.id, role.name]);
    stmt.dispose();
  }

  List<Role> getAll() {
    final stmt = db.sqlite.prepare('SELECT * FROM roles;');
    final result = stmt.select();
    stmt.dispose();
    return result.map((row) => Role.fromMap(row)).toList();
  }

  Role? getById(String id) {
    final stmt = db.sqlite.prepare('SELECT * FROM roles WHERE id = ?;');
    final result = stmt.select([id]);
    stmt.dispose();
    if (result.isEmpty) return null;
    return Role.fromMap(result.first);
  }

  void update(Role role) {
    final stmt = db.sqlite.prepare('UPDATE roles SET name = ? WHERE id = ?;');
    stmt.execute([role.name, role.id]);
    stmt.dispose();
  }

  void delete(String id) {
    final stmt = db.sqlite.prepare('DELETE FROM roles WHERE id = ?;');
    stmt.execute([id]);
    stmt.dispose();
  }
}