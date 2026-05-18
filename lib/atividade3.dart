import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

// --- LÓGICA (TarefaProvider) ---
class TarefaProvider extends ChangeNotifier {
  late Box _box;
  List<String> _tarefas = [];

  List<String> get tarefas => _tarefas;

  // Construtor: Carrega os dados do Hive assim que a classe é criada
  TarefaProvider() {
    _box = Hive.box('tarefasBox');
    // Busca a lista salva. Se não houver nada, retorna uma lista vazia.
    _tarefas = List<String>.from(_box.get('lista', defaultValue: []));
  }

  // Método para adicionar tarefa
  void adicionarTarefa(String novaTarefa) {
    if (novaTarefa.isNotEmpty) {
      _tarefas.add(novaTarefa);
      _sincronizar();
    }
  }

  // Método para remover tarefa
  void removerTarefa(int index) {
    _tarefas.removeAt(index);
    _sincronizar();
  }

  // Sincroniza o Hive e a Interface
  void _sincronizar() {
    _box.put('lista', _tarefas); // Salva no banco
    notifyListeners();           // Atualiza a tela
  }
}

// --- INTERFACE (Atividade3Page) ---
class Atividade3Page extends StatelessWidget {
  Atividade3Page({super.key});

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Consumer<TarefaProvider>( // Consumer envolvendo a lógica
            builder: (context, tarefaProvider, child) {
              return Column(
                children: [
                  const Text(
                    "Minhas Tarefas",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  // Campo para nova tarefa
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          decoration: const InputDecoration(
                            labelText: "Nova tarefa...",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {
                          tarefaProvider.adicionarTarefa(_controller.text);
                          _controller.clear();
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.all(18),
                        ),
                        child: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Lista de tarefas
                  Expanded(
                    child: ListView.builder(
                      itemCount: tarefaProvider.tarefas.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            title: Text(tarefaProvider.tarefas[index]),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => tarefaProvider.removerTarefa(index),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}