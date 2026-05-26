import 'package:flutter/material.dart';

import '../models/mesa.dart';
import '../services/mesa_service.dart';

import '../widgets/mesa_card.dart';
import 'pedido_screen.dart';

class MesasScreen extends StatefulWidget {
  const MesasScreen({super.key});

  @override
  State<MesasScreen> createState() => _MesasScreenState();
}

class _MesasScreenState extends State<MesasScreen> {
  final MesaService mesaService = MesaService();

  List<Mesa> mesas = [];

  @override
  void initState() {
    super.initState();
    carregarMesas();
  }

  Future<void> carregarMesas() async {
    final lista = await mesaService.listarMesas();

    setState(() {
      mesas = lista;
    });
  }

  Future<void> abrirMesa(Mesa mesa) async {
    mesa.ocupada = true;
    mesa.garcom = 'Ricardo';

    await mesaService.atualizarMesa(mesa);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mesas')),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.builder(
          itemCount: mesas.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.9,
          ),

          itemBuilder: (context, index) {
            final mesa = mesas[index];

            return MesaCard(
              mesa: mesa,

              onTap: () async {
                if (!mesa.ocupada) {
                  await abrirMesa(mesa);
                }

                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => PedidoScreen(mesa: mesa)),
                );

                carregarMesas();
              },
            );
          },
        ),
      ),
    );
  }
}
