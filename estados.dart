import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FocoPage(),
    );
  }
}
//
class FocoPage extends StatefulWidget {
  const FocoPage({super.key});

  @override
  State<FocoPage> createState() => _FocoPageState();
}

class _FocoPageState extends State<FocoPage> {
  bool focoEncendido = false;

  void cambiarEstadoFoco() {
    setState(() {
      focoEncendido = !focoEncendido;
    });
  }

  // 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Foco'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lightbulb,
              size: 120,
              color: focoEncendido ? Colors.yellow : Colors.grey,
            ),
            const SizedBox(height: 20),
            Text(
              focoEncendido ? 'Foco Encendido' : 'Foco Apagado',
              style: const TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: cambiarEstadoFoco,
        child: const Icon(Icons.power_settings_new),
      ),
    );
  }
}