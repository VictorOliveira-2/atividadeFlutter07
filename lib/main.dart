import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

// Certifique-se que estes arquivos existem na sua pasta lib
import 'atividade1.dart';
import 'atividade2.dart';
import 'atividade3.dart';

void main() async {
  // 1. Inicialização de segurança do Flutter
  WidgetsFlutterBinding.ensureInitialized();
  
  // 2. Inicialização do Hive (Para Atividades 1 e 3)
  await Hive.initFlutter();
  await Hive.openBox('configBox');   // Box da Atividade 1
  await Hive.openBox('tarefasBox');  // Box da Atividade 3

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Contador()),      // Da Atividade 2
        ChangeNotifierProvider(create: (context) => TarefaProvider()), // Da Atividade 3
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        
        // home: Atividade1Page(), // Exercício 1 (Cores)
        
        // home: Atividade2Page(), // Exercício 2 (Contador)
        
        home: Atividade3Page(), // Exercício 3 (Lista de Tarefas)
        
        // ==========================================================
      ),
    ),
  );
}