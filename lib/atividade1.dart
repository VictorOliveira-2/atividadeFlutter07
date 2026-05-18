import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Atividade1Page extends StatefulWidget {
  const Atividade1Page({super.key});

  @override
  State<Atividade1Page> createState() => _Atividade1PageState();
}

class _Atividade1PageState extends State<Atividade1Page> {
  final myBox = Hive.box('configBox');
  late String _modo;

  @override
  void initState() {
    super.initState();
    // Recupera o estado salvo ou usa o padrão
    _modo = myBox.get('estado', defaultValue: 'Modo Relax');
  }

  void _alternar() {
    setState(() {
      _modo = (_modo == 'Modo Relax') ? 'Modo Focado' : 'Modo Relax';
      // Salva a alteração no Hive
      myBox.put('estado', _modo);
    });
  }

  @override
  Widget build(BuildContext context) {
    Color corFundo = (_modo == 'Modo Relax') ? Colors.green : Colors.blue;

    return Scaffold(
      backgroundColor: corFundo,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _modo,
                style: const TextStyle(
                  fontSize: 35, 
                  fontWeight: FontWeight.bold, 
                  color: Colors.white
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _alternar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: corFundo,
                ),
                child: const Text("ALTERNAR ESTADO"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}