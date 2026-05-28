import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> main() async {
  print('=== Exercício 1: Lista de Utilizadores (GitHub) ===\n');
  
  List<Map<String, String>> utilizadores = await fetchUsers();
  
  print('Utilizadores (nome, usuário, URL):\n');
  for (Map<String, String> user in utilizadores) {
    print('Nome: ${user['name']}');
    print('Usuário: ${user['login']}');
    print('URL: ${user['url']}');
    print('---');
  }
}

Future<List<Map<String, String>>> fetchUsers() async {
  String url = 'https://api.github.com/users?per_page=10';
  
  try {
    Map<String, String> headers = {
      'User-Agent': 'Dart-App',
      'Accept': 'application/json',
    };
    
    print('Carregando dados...\n');
    http.Response response = await http.get(Uri.parse(url), headers: headers);
    
    if (response.statusCode == 200) {
      List<dynamic> jsonData = jsonDecode(response.body);
      List<Map<String, String>> users = [];
      
      for (dynamic item in jsonData) {
        Map<String, dynamic> user = item as Map<String, dynamic>;
        
        String name = user['login'] as String;
        String login = user['login'] as String;
        String url = user['html_url'] as String;
        
        Map<String, String> userInfo = {
          'name': name,
          'login': login,
          'url': url,
        };
        
        users.add(userInfo);
      }
      
      return users;
    } else {
      throw Exception('Erro ao carregar dados: ${response.statusCode}');
    }
  } catch (e) {
    print('Erro na requisição: $e');
    return [];
  }
}
