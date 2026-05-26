import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'package:aiquefome/database/seed.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SeedDatabase.seedProdutos();
  await SeedDatabase.seedMesas();

  runApp(const RestauranteApp());
}

class RestauranteApp extends StatelessWidget {
  const RestauranteApp({super.key});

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

      home: const HomeScreen(),
    );
  }
}
