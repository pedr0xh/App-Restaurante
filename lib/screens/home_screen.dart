import 'package:flutter/material.dart';
import 'mesas_screen.dart';
import 'admin_screen.dart';

void main() {
  runApp(const HomeScreen());
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digital Calm POS',

      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF9F9F9),
        fontFamily: 'Inter',
        primaryColor: const Color(0xFFA83639),
      ),

      home: const TelaInicial(),
    );
  }
}

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: Row(
          children: const [
            Icon(Icons.restaurant, color: Color(0xFFA83639)),

            SizedBox(width: 10),

            Text(
              'Digital Calm POS',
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

            icon: const Icon(Icons.account_circle, color: Color(0xFFA83639)),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            children: [
              const SizedBox(height: 30),

              // LOGO
              Container(
                width: 140,
                height: 140,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFDEBFBE)),

                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTbBl5L7vxCudkcPsk9F4ZoK6NeB4qJhE0vig&s',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // TITULO
              const Text(
                'Bem-vindo',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1C1C),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Gestão eficiente para seu restaurante.',
                textAlign: TextAlign.center,

                style: TextStyle(fontSize: 18, color: Color(0xFF574140)),
              ),

              const SizedBox(height: 40),

              // BOTAO ENTRAR
              botaoPrincipal(
                icon: Icons.login,
                titulo: 'Entrar',
                subtitulo: 'Acesso para equipe e gerência',
                cor: const Color(0xFFA83639),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AdminScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              // BOTAO MESAS
              botaoPrincipal(
                icon: Icons.table_restaurant,
                titulo: 'Ver Mesas',
                subtitulo: 'Mapa de salão em tempo real',
                cor: const Color(0xFF586062),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MesasScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 40),

              // CARDS INFERIORES
              Row(
                children: [
                  Expanded(
                    child: infoCard(
                      icon: Icons.speed,
                      texto: 'Alta Performance',
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: infoCard(
                      icon: Icons.check_circle,
                      texto: 'Zero Fricção',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      // NAVBAR
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),

          BottomNavigationBarItem(
            icon: Icon(Icons.table_restaurant),
            label: 'Tables',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),

          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Admin'),
        ],
      ),
    );
  }

  Widget botaoPrincipal({
    required IconData icon,
    required String titulo,
    required String subtitulo,
    required Color cor,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: cor,
          padding: const EdgeInsets.all(20),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),

        onPressed: onTap,

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Icon(icon, color: Colors.white, size: 30),
                ),

                const SizedBox(width: 16),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      titulo,
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      subtitulo,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ],
            ),

            const Icon(Icons.chevron_right, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget infoCard({required IconData icon, required String texto}) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFFF3F3F3),
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(icon, color: const Color(0xFFA83639)),

          const SizedBox(height: 10),

          Text(texto, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
