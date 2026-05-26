import 'package:flutter/material.dart';

class PedidoMesaScreen extends StatefulWidget {
  const PedidoMesaScreen({super.key});

  @override
  State<PedidoMesaScreen> createState() => _PedidoMesaScreenState();
}

class _PedidoMesaScreenState extends State<PedidoMesaScreen> {
  final List<String> categorias = [
    'Todos',
    'Entradas',
    'Pratos Principais',
    'Bebidas',
    'Sobremesas',
  ];

  int categoriaSelecionada = 0;

  final List<Map<String, dynamic>> produtos = [
    {
      'nome': 'Salada Tropical',
      'descricao':
          'Mix de folhas verdes, frutas da estação, castanhas e molho cítrico especial da casa.',
      'preco': 42.90,
      'quantidade': 1,
      'imagem':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAKcyRhnh1JWC5bZhJZ6xcfKPUCM_x-XmZYFvCnMLfTBPMgpS03DsUfBdtaybqw4h1ft4migGkS1Swa8NS-C-JEWd8X08-FkToS_5KPlsY3Ff6PnkZd4Ithftimk4itizpCv2Yt5ZrXepgj5YfkpHNC1eQj7nkqIZSDAX-FFPqZzeE7zfuwfQowbG_FilwsZzx3gj293L5FmVpO9p7VPkieYTgJ1wnQ657MCyr1ZxdbhOeZ_DYWnMzWvvPOWI06ZPTwpAnDURSnWr41',
    },
    {
      'nome': 'Filé au Poivre',
      'descricao':
          'Corte nobre de filé mignon grelhado com crosta de pimentas e molho roti cremoso.',
      'preco': 89.00,
      'quantidade': 0,
      'imagem':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuC5QER3z8t6oCHrZNqFCwYhflEsmcrfJNwA3t7HGG5EDl6gkYqbhbItgzkdiP9ZiQbfCLgMwPrtBU6HhjuqKr-CwJwswYlfQZLwESK_O7jPGPVZnbct33tX3gTm6lme658ghHa9L__pztT389ASp5jhSg_rF-RZhZYGBEIoEm2Lx660LHzP0GKrkf5_GvdBVyeSi0xN1lTC9dYITz_1jzg8PH9I6tmRnF5TumDX0PNamyUv3QFvDSRekNXAQqNelxPbO5xHNrg1KlNB',
    },
    {
      'nome': 'Pizza Margherita',
      'descricao':
          'Massa artesanal, pomodoro italiano, mussarela de búfala e manjericão fresco.',
      'preco': 64.50,
      'quantidade': 0,
      'imagem':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAPkio3girek-QGW4qlB-13QVbovjAMqef_n--Q1AEFXMpEceC2pBUQ1ayd-b5QXcJtYiSp8D9BPrY1qu7xLNcS5JqF3iUOCdhEOXUAOU0LPbwOg7DRN0qx3oXbq3XgmcmLksA1Ojk98FD6mAoL3P3qtwCruNmtoDr1_-k8ipRf5AUQ2Pe3MGopKJqnneo5dSUSEEskX8FSrH4n5FF4uJB2XywCCU665DXTraY4dXAtNVojWk3K_tflLvOXRoy6crAY_aD285-gtBhz',
    },
  ];

  void aumentarQuantidade(int index) {
    setState(() {
      produtos[index]['quantidade']++;
    });
  }

  void diminuirQuantidade(int index) {
    setState(() {
      if (produtos[index]['quantidade'] > 0) {
        produtos[index]['quantidade']--;
      }
    });
  }

  int get totalItens {
    int total = 0;

    for (var produto in produtos) {
      total += produto['quantidade'] as int;
    }

    return total;
  }

  double get valorTotal {
    double total = 0;

    for (var produto in produtos) {
      total += (produto['quantidade'] as int) * (produto['preco'] as double);
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Mesa 14',
              style: TextStyle(
                color: Color(0xFFA83639),
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            Text(
              'Garçom: Ricardo',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(
              Icons.account_circle,
              color: Color(0xFFA83639),
              size: 30,
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFA83639),
        onPressed: () {},
        child: const Icon(Icons.edit_note),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE0E0E0))),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Itens no Pedido',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        Text(
                          '$totalItens itens',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Valor Total',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        Text(
                          'R\$ ${valorTotal.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Color(0xFFA83639),
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.receipt_long),
                      label: const Text('Ver Comanda'),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF586062),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.payments),
                      label: const Text('Fechar Conta'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              scrollDirection: Axis.horizontal,
              itemCount: categorias.length,
              itemBuilder: (context, index) {
                final selecionado = categoriaSelecionada == index;

                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ChoiceChip(
                    label: Text(categorias[index]),
                    selected: selecionado,
                    onSelected: (_) {
                      setState(() {
                        categoriaSelecionada = index;
                      });
                    },
                    selectedColor: const Color(0xFFA83639),
                    labelStyle: TextStyle(
                      color: selecionado ? Colors.white : Colors.black87,
                    ),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: produtos.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.78,
              ),
              itemBuilder: (context, index) {
                final produto = produtos[index];

                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(18),
                              topRight: Radius.circular(18),
                            ),
                            child: Image.network(
                              produto['imagem'],
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),

                          Positioned(
                            top: 12,
                            right: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'R\$ ${produto['preco'].toStringAsFixed(2)}',
                                style: const TextStyle(
                                  color: Color(0xFFA83639),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                produto['nome'],
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                produto['descricao'],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(color: Colors.grey),
                              ),

                              const Spacer(),

                              Row(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF1F1F1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      children: [
                                        IconButton(
                                          onPressed: () {
                                            diminuirQuantidade(index);
                                          },
                                          icon: const Icon(Icons.remove),
                                        ),

                                        Text(
                                          produto['quantidade'].toString(),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        IconButton(
                                          onPressed: () {
                                            aumentarQuantidade(index);
                                          },
                                          icon: const Icon(Icons.add),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const Spacer(),

                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFA83639),
                                      foregroundColor: Colors.white,
                                    ),
                                    onPressed: () {
                                      aumentarQuantidade(index);
                                    },
                                    child: const Text('Adicionar'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
