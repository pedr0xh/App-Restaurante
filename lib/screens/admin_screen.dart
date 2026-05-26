import 'package:flutter/material.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: const Row(
          children: [
            Icon(Icons.restaurant, color: Color(0xFFA83639)),

            SizedBox(width: 10),

            Text(
              'Administração',
              style: TextStyle(
                color: Color(0xFFA83639),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {},

            icon: const Icon(Icons.account_circle, color: Color(0xFF574140)),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFA83639),

        onPressed: () {},

        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            // ESTATISTICAS
            Row(
              children: [
                Expanded(
                  flex: 2,

                  child: statCard(
                    titulo: 'Vendas Diárias',
                    valor: 'R\$ 4.280,00',
                    subtitulo: '12% em relação a ontem',
                    icon: Icons.trending_up,
                    destaque: true,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: statCard(
                    titulo: 'Pedidos',
                    valor: '18',
                    subtitulo: 'ativos',
                    icon: Icons.receipt_long,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: statCard(
                    titulo: 'Ocupação',
                    valor: '85%',
                    subtitulo: '17 de 20 mesas',
                    icon: Icons.table_restaurant,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // CARDS
            adminCard(
              imagem:
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuAWArriIV_NZak9Ygvjg7n_kIU-Im0JX7v6vWY-jFqX9ROelJaWBKl8_eav6eHCWCuuC3oS51LXoDHpiHKzKbpAujoXFQEIkeY7DQKZrsPFpbxnaIJcMCrE4TWZg__aYXKc_KkopKRCbtsyiRzipnuElysdW-C7FBt1HPdYU5El788GjBCzgcsSCP0QyFez69M6RpEhOnuz_MfxO6T8zWKddrvF-94FnA_GBCSDFtdgjoYOtBkdEKpve9AEui9jMDU_L6jdOwU1ONsV',

              titulo: 'Cadastro de Produtos',

              descricao:
                  'Gerencie seu cardápio, adicione novos itens e controle disponibilidade.',

              botao: 'Abrir Catálogo',

              icon: Icons.inventory_2,
            ),

            const SizedBox(height: 16),

            adminCard(
              imagem:
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuB3gBmY22porgShoekzvwlJUy8lQM4505LXXjuWIZgrastScHwHViU1TMDfF4SBtQvh7cJp-T1UKm4g4RmqibHbSuh8QJO7zTGA6_YnW-H8wLdWNGG3zD69wyCR3vJhmuWb0UVkOad2ZUCFgIZdSPeptaGY4BE6qXnReK2t8XXs8N9kpNDXifqrnU6EO29KcwIm9ScLxHLW8EutCgSWaSj5yhlboumgyyBGOVCXyf_sJ31xZt8SqtFNE_cZCnO_pO420wvKnODlj6fL',

              titulo: 'Cadastro de Mesas',

              descricao: 'Configure mesas e organize o salão do restaurante.',

              botao: 'Mapa do Salão',

              icon: Icons.table_restaurant,
            ),

            const SizedBox(height: 16),

            adminCard(
              imagem:
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuCoeN54ukJU5ch2bxkWgDbtHL4Hh3c0D_cf4fvlZPXce8A9xbXDXxIyV46Gt-mQbfzrQacHZzk84zlXifJgOs7T7evDf3ioPR7sdnBz-2HxLvi-kXyyAH-gwENd8yrSfDdM1-RtxDhS-AY-uAXLRKNGh3NwFKpyfiT03zh7osp3Qnk7mP03ZLvHYacc3efV-Nle5JgFqRLE0XhpuSJV2Q31shiiZaXa93Atgz2lmYRHZ0DRcuyH9FjjpdXgMAllEy63txDzsFhQqN0a',

              titulo: 'Histórico de Pedidos',

              descricao: 'Visualize vendas e relatórios detalhados.',

              botao: 'Ver Histórico',

              icon: Icons.history,
            ),

            const SizedBox(height: 24),

            // PEDIDOS RECENTES
            Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    'Últimos Pedidos',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  pedidoItem(
                    mesa: 'Mesa 04',
                    info: '2 itens • 14:20',
                    status: 'Pago',
                    cor: Colors.green,
                  ),

                  pedidoItem(
                    mesa: 'Mesa 12',
                    info: '5 itens • 14:15',
                    status: 'Pendente',
                    cor: Colors.orange,
                  ),

                  pedidoItem(
                    mesa: 'Viagem #88',
                    info: '1 item • 14:02',
                    status: 'Pronto',
                    cor: const Color(0xFFA83639),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget statCard({
    required String titulo,
    required String valor,
    required String subtitulo,
    required IconData icon,
    bool destaque = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(titulo, style: const TextStyle(color: Color(0xFF574140))),

          const SizedBox(height: 10),

          Text(
            valor,

            style: TextStyle(
              fontSize: destaque ? 28 : 24,
              fontWeight: FontWeight.bold,
              color: destaque ? const Color(0xFFA83639) : Colors.black,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              Icon(icon, size: 18, color: const Color(0xFF586062)),

              const SizedBox(width: 6),

              Expanded(
                child: Text(
                  subtitulo,
                  style: const TextStyle(color: Color(0xFF586062)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget adminCard({
    required String imagem,
    required String titulo,
    required String descricao,
    required String botao,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),

            child: Stack(
              children: [
                Image.network(
                  imagem,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

                Container(height: 180, color: Colors.black.withOpacity(0.3)),

                Positioned(
                  bottom: 16,
                  left: 16,

                  child: Icon(icon, color: Colors.white, size: 30),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  descricao,
                  style: const TextStyle(color: Color(0xFF574140)),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF586062),
                      padding: const EdgeInsets.all(16),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    onPressed: () {},

                    icon: const Icon(Icons.arrow_forward, color: Colors.white),

                    label: Text(
                      botao,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget pedidoItem({
    required String mesa,
    required String info,
    required String status,
    required Color cor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(mesa, style: const TextStyle(fontWeight: FontWeight.bold)),

              Text(info, style: const TextStyle(color: Color(0xFF574140))),
            ],
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),

            decoration: BoxDecoration(
              color: cor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),

            child: Text(
              status,

              style: TextStyle(color: cor, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
