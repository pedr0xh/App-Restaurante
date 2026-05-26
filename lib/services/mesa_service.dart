import '../database/database_helper.dart';
import '../models/mesa.dart';

class MesaService {
  Future<int> inserirMesa(Mesa mesa) async {
    final db = await DatabaseHelper.instance.database;

    return await db.insert('mesas', mesa.toMap());
  }

  Future<List<Mesa>> listarMesas() async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query('mesas');

    return result.map((e) => Mesa.fromMap(e)).toList();
  }

  Future<void> atualizarMesa(Mesa mesa) async {
    final db = await DatabaseHelper.instance.database;

    await db.update(
      'mesas',
      mesa.toMap(),
      where: 'id = ?',
      whereArgs: [mesa.id],
    );
  }

  Future<void> deletarMesa(int id) async {
    final db = await DatabaseHelper.instance.database;

    await db.delete('mesas', where: 'id = ?', whereArgs: [id]);
  }
}
