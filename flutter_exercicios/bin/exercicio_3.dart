import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

Future<void> main() async {
  bool continuar = true;
  
  while (continuar) {
    print('\n=== Exercício 3: Lista de Tarefas ===\n');
    
    List<Map<String, dynamic>> tarefas = await fetchTasks();
    
    if (tarefas.isNotEmpty) {
      showTasks(tarefas);
      
      stdout.write('\nDigite "r" para recarregar ou "sair" para sair: ');
      String? input = stdin.readLineSync();
      
      if (input?.toLowerCase() == 'sair') {
        continuar = false;
        print('Até logo!');
      } else if (input?.toLowerCase() != 'r') {
        continuar = false;
      }
    } else {
      continuar = false;
    }
  }
}

void showTasks(List<Map<String, dynamic>> tarefas) {
  print('Tarefas (primeiras 20):\n');
  
  for (int i = 0; i < tarefas.length && i < 20; i++) {
    Map<String, dynamic> tarefa = tarefas[i];
    
    String id = tarefa['id'].toString();
    String titulo = tarefa['title'] as String;
    bool completed = tarefa['completed'] as bool;
    
    String status = completed ? '✓' : '✗';
    
    print('[$status] $id. $titulo');
  }
}

Future<List<Map<String, dynamic>>> fetchTasks() async {
  String url = 'https://jsonplaceholder.typicode.com/todos';
  
  try {
    Map<String, String> headers = {
      'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)',
      'Accept': 'application/json',
    };
    
    print('Carregando tarefas...');
    http.Response response = await http.get(Uri.parse(url), headers: headers);
    
    if (response.statusCode == 200) {
      List<dynamic> jsonData = jsonDecode(response.body);
      List<Map<String, dynamic>> tasks = [];
      
      for (dynamic item in jsonData) {
        Map<String, dynamic> task = item as Map<String, dynamic>;
        tasks.add(task);
      }
      
      print('✓ ${tasks.length} tarefas carregadas');
      return tasks;
    } else {
      throw Exception('Erro ao carregar tarefas: ${response.statusCode}');
    }
  } catch (e) {
    print('Erro na requisição: $e');
    return [];
  }
}
