import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// CLASSE DE LÓGICA (MODEL)
class Contador extends ChangeNotifier {
  int _valor = 0;
  int get valor => _valor;

  void incrementar() {
    _valor++;
    notifyListeners(); // Notifica a UI para atualizar
  }

  void decrementar() {
    _valor--;
    notifyListeners(); // Notifica a UI para atualizar
  }
}

// INTERFACE (UI)
class Atividade2Page extends StatelessWidget {
  const Atividade2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Valor do Contador:",
                style: TextStyle(fontSize: 22, color: Colors.grey),
              ),
              // O Consumer escuta as mudanças na classe Contador
              Consumer<Contador>(
                builder: (context, contador, child) => Text(
                  '${contador.valor}',
                  style: const TextStyle(
                    fontSize: 100, 
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => context.read<Contador>().incrementar(),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                    child: const Text("Incrementar"),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () => context.read<Contador>().decrementar(),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                    child: const Text("Decrementar"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}