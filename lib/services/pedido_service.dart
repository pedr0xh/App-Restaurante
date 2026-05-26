import '../database/database_helper.dart';
import '../models/pedido.dart';

class PedidoService {
  Future<int> inserirPedido(Pedido pedido) async {
    final db = await DatabaseHelper.instance.database;

    return await db.insert('pedidos', pedido.toMap());
  }

  Future<List<Pedido>> listarPedidosMesa(int mesaId) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'pedidos',
      where: 'mesa_id = ?',
      whereArgs: [mesaId],
    );

    return result.map((e) => Pedido.fromMap(e)).toList();
  }

  Future<void> deletarPedido(int id) async {
    final db = await DatabaseHelper.instance.database;

    await db.delete('pedidos', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> fecharMesa(int mesaId) async {
    final db = await DatabaseHelper.instance.database;

    await db.delete('pedidos', where: 'mesa_id = ?', whereArgs: [mesaId]);
  }

  Future<Pedido?> buscarPedidoMesaProduto(int mesaId, int produtoId) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'pedidos',
      where: 'mesa_id = ? AND produto_id = ? AND status = ?',
      whereArgs: [mesaId, produtoId, 'aberto'],
    );

    if (result.isEmpty) {
      return null;
    }

    return Pedido.fromMap(result.first);
  }

  Future<void> atualizarPedido(Pedido pedido) async {
    final db = await DatabaseHelper.instance.database;

    await db.update(
      'pedidos',
      pedido.toMap(),
      where: 'id = ?',
      whereArgs: [pedido.id],
    );
  }

  Future<List<Map<String, dynamic>>> listarCarrinho(int mesaId) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.rawQuery(
      '''
    SELECT 
      pedidos.id,
      pedidos.quantidade,
      produtos.nome,
      produtos.preco,
      produtos.imagem
    FROM pedidos
    INNER JOIN produtos
      ON produtos.id = pedidos.produto_id
    WHERE pedidos.mesa_id = ?
    AND pedidos.status = 'aberto'
  ''',
      [mesaId],
    );

    return result;
  }

  Future<void> atualizarPedidoQuantidade(int pedidoId, int quantidade) async {
    final db = await DatabaseHelper.instance.database;

    await db.update(
      'pedidos',
      {'quantidade': quantidade},
      where: 'id = ?',
      whereArgs: [pedidoId],
    );
  }
}
