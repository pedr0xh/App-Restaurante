import '../database/database_helper.dart';
import '../models/produto.dart';

class ProdutoService {
  Future<int> inserirProduto(Produto produto) async {
    final db = await DatabaseHelper.instance.database;

    return await db.insert('produtos', produto.toMap());
  }

  Future<List<Produto>> listarProdutos() async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query('produtos');

    return result.map((e) => Produto.fromMap(e)).toList();
  }

  Future<Produto> buscarProdutoPorId(int id) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query('produtos', where: 'id = ?', whereArgs: [id]);

    return Produto.fromMap(result.first);
  }

  Future<void> deletarProduto(int id) async {
    final db = await DatabaseHelper.instance.database;

    await db.delete('produtos', where: 'id = ?', whereArgs: [id]);
  }
}
