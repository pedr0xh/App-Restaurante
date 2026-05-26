import '../models/produto.dart';
import '../services/produto_service.dart';
import '../models/mesa.dart';
import '../services/mesa_service.dart';

class SeedDatabase {
  static Future<void> seedProdutos() async {
    final produtoService = ProdutoService();

    final produtos = await produtoService.listarProdutos();

    if (produtos.isNotEmpty) {
      return;
    }

    await produtoService.inserirProduto(
      Produto(
        nome: 'Pizza Calabresa',
        descricao: 'Pizza com queijo e calabresa',
        preco: 59.90,
        categoria: 'Pizza',
        imagem: 'https://images.unsplash.com/photo-1513104890138-7c749659a591',
      ),
    );

    await produtoService.inserirProduto(
      Produto(
        nome: 'Hambúrguer Artesanal',
        descricao: 'Hambúrguer cheddar e bacon',
        preco: 32.50,
        categoria: 'Lanches',
        imagem: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd',
      ),
    );

    await produtoService.inserirProduto(
      Produto(
        nome: 'Batata Frita',
        descricao: 'Porção grande crocante',
        preco: 22.00,
        categoria: 'Porções',
        imagem: 'https://images.unsplash.com/photo-1576107232684-1279f390859f',
      ),
    );

    await produtoService.inserirProduto(
      Produto(
        nome: 'Refrigerante',
        descricao: 'Lata 350ml',
        preco: 7.00,
        categoria: 'Bebidas',
        imagem: 'https://images.unsplash.com/photo-1629203851122-3726ecdf080e',
      ),
    );
  }

  static Future<void> seedMesas() async {
    final mesaService = MesaService();

    final mesas = await mesaService.listarMesas();

    if (mesas.isNotEmpty) {
      return;
    }

    for (int i = 1; i <= 10; i++) {
      await mesaService.inserirMesa(Mesa(numero: i));
    }
  }
}
