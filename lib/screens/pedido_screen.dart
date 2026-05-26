import 'package:flutter/material.dart';

import '../models/mesa.dart';
import '../models/pedido.dart';
import '../models/produto.dart';

import '../services/pedido_service.dart';
import '../services/produto_service.dart';
import '../services/mesa_service.dart';

import 'carrinho_screen.dart';

class PedidoScreen extends StatefulWidget {
  final Mesa mesa;

  const PedidoScreen({super.key, required this.mesa});

  @override
  State<PedidoScreen> createState() => _PedidoScreenState();
}

class _PedidoScreenState extends State<PedidoScreen> {
  final ProdutoService produtoService = ProdutoService();
  final PedidoService pedidoService = PedidoService();
  final MesaService mesaService = MesaService();

  List<Produto> produtos = [];

  @override
  void initState() {
    super.initState();
    carregarProdutos();
  }

  Future<void> carregarProdutos() async {
    final lista = await produtoService.listarProdutos();

    setState(() {
      produtos = lista;
    });
  }

  Future<void> adicionarItem(Produto produto) async {
    final pedidoExistente = await pedidoService.buscarPedidoMesaProduto(
      widget.mesa.id!,
      produto.id!,
    );

    if (pedidoExistente != null) {
      pedidoExistente.quantidade++;

      await pedidoService.atualizarPedido(pedidoExistente);
    } else {
      await pedidoService.inserirPedido(
        Pedido(
          mesaId: widget.mesa.id!,
          produtoId: produto.id!,
          quantidade: 1,
          status: 'aberto',
        ),
      );
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('${produto.nome} adicionado')));
  }

  Future<void> fecharMesa() async {
    await pedidoService.fecharMesa(widget.mesa.id!);

    widget.mesa.ocupada = false;
    widget.mesa.garcom = '';
    widget.mesa.tempo = 0;

    await mesaService.atualizarMesa(widget.mesa);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mesa ${widget.mesa.numero}'),

        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),

            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CarrinhoScreen(mesa: widget.mesa),
                ),
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Text(
                'Selecione os produtos',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: produtos.length,

                itemBuilder: (context, index) {
                  final produto = produtos[index];

                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(produto.imagem),
                      ),

                      title: Text(produto.nome),

                      subtitle: Text('R\$ ${produto.preco.toStringAsFixed(2)}'),

                      trailing: ElevatedButton(
                        onPressed: () => adicionarItem(produto),

                        child: const Text('Adicionar'),
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.all(18),
                ),

                onPressed: fecharMesa,

                child: const Text(
                  'Fechar Mesa',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
