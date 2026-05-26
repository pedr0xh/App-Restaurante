import 'package:flutter/material.dart';

import '../models/mesa.dart';
import '../services/pedido_service.dart';

class CarrinhoScreen extends StatefulWidget {
  final Mesa mesa;

  const CarrinhoScreen({super.key, required this.mesa});

  @override
  State<CarrinhoScreen> createState() => _CarrinhoScreenState();
}

class _CarrinhoScreenState extends State<CarrinhoScreen> {
  final PedidoService pedidoService = PedidoService();

  List<Map<String, dynamic>> carrinho = [];

  double total = 0;

  @override
  void initState() {
    super.initState();

    carregarCarrinho();
  }

  Future<void> carregarCarrinho() async {
    final lista = await pedidoService.listarCarrinho(widget.mesa.id!);

    double soma = 0;

    for (var item in lista) {
      soma += item['preco'] * item['quantidade'];
    }

    setState(() {
      carrinho = lista;
      total = soma;
    });
  }

  Future<void> aumentarQuantidade(Map<String, dynamic> item) async {
    final novaQuantidade = item['quantidade'] + 1;

    await pedidoService.atualizarPedidoQuantidade(item['id'], novaQuantidade);

    await carregarCarrinho();
  }

  Future<void> diminuirQuantidade(Map<String, dynamic> item) async {
    final novaQuantidade = item['quantidade'] - 1;

    if (novaQuantidade >= 1) {
      await pedidoService.atualizarPedidoQuantidade(item['id'], novaQuantidade);
    } else {
      await pedidoService.deletarPedido(item['id']);
    }

    await carregarCarrinho();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Carrinho Mesa ${widget.mesa.numero}')),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: carrinho.length,

              itemBuilder: (context, index) {
                final item = carrinho[index];

                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(item['imagem']),
                    ),

                    title: Text(item['nome']),

                    subtitle: Text('R\$ ${item['preco']}'),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        IconButton(
                          onPressed: () async {
                            await diminuirQuantidade(item);

                            carregarCarrinho();
                          },

                          icon: const Icon(Icons.remove),
                        ),

                        Text(item['quantidade'].toString()),

                        IconButton(
                          onPressed: () async {
                            await aumentarQuantidade(item);

                            carregarCarrinho();
                          },

                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              children: [
                Text(
                  'Total: R\$ ${total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.all(18),
                    ),

                    onPressed: () async {
                      await pedidoService.fecharMesa(widget.mesa.id!);

                      Navigator.pop(context);
                    },

                    child: const Text('Finalizar Pedido'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
