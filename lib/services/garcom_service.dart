import '../database/database_helper.dart';
import '../models/garcom.dart';

class GarcomService {
  Future<int> inserirGarcom(Garcom garcom) async {
    final db = await DatabaseHelper.instance.database;

    return await db.insert('garcons', garcom.toMap());
  }

  Future<List<Garcom>> listarGarcons() async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query('garcons');

    return result.map((e) => Garcom.fromMap(e)).toList();
  }
}
