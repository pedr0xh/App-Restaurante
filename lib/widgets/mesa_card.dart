import 'package:flutter/material.dart';
import '../models/mesa.dart';

class MesaCard extends StatelessWidget {
  final Mesa mesa;
  final VoidCallback onTap;

  const MesaCard({super.key, required this.mesa, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),

          border: Border.all(color: const Color(0xFFDEBFBE)),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text(
                  'Mesa ${mesa.numero}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(
                    color: mesa.ocupada
                        ? Colors.red.shade100
                        : Colors.green.shade100,

                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Text(
                    mesa.ocupada ? 'Ocupada' : 'Livre',
                    style: TextStyle(
                      color: mesa.ocupada ? Colors.red : Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            if (mesa.ocupada)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text('Garçom: ${mesa.garcom}'),
                  Text('Tempo: ${mesa.tempo} min'),
                ],
              ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFA83639),
                minimumSize: const Size(double.infinity, 45),
              ),

              onPressed: onTap,

              child: Text(mesa.ocupada ? 'Abrir Pedido' : 'Ocupar Mesa'),
            ),
          ],
        ),
      ),
    );
  }
}
