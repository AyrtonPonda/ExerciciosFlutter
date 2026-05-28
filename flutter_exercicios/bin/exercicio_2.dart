import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

Future<void> main() async {
  print('=== Exercício 2: Detalhe do Utilizador (GitHub) ===\n');
  
  List<Map<String, dynamic>> utilizadores = await fetchUsers();
  
  print('Seleccione um utilizador (digite o número):\n');
  for (int i = 0; i < utilizadores.length; i++) {
    print('${i + 1}. ${utilizadores[i]['login']}');
  }
  
  stdout.write('\nOpção: ');
  String? input = stdin.readLineSync();
  
  int? opcao = int.tryParse(input ?? '');
  
  if (opcao != null && opcao >= 1 && opcao <= utilizadores.length) {
    String login = utilizadores[opcao - 1]['login'] as String;
    Map<String, dynamic>? detalhes = await fetchUserDetails(login);
    
    if (detalhes != null) {
      showUserDetails(detalhes);
    }
  } else {
    print('Opção inválida!');
  }
}

void showUserDetails(Map<String, dynamic> user) {
  print('\n=== Detalhe do Utilizador ===\n');
  print('Nome: ${user['name'] ?? 'N/A'}');
  print('Usuário: ${user['login']}');
  print('Bio: ${user['bio'] ?? 'N/A'}');
  print('Localização: ${user['location'] ?? 'N/A'}');
  print('Followers: ${user['followers']}');
  print('Following: ${user['following']}');
  print('Repositórios Públicos: ${user['public_repos']}');
  print('URL: ${user['html_url']}');
}

Future<List<Map<String, dynamic>>> fetchUsers() async {
  String url = 'https://api.github.com/users?per_page=10';
  
  try {
    Map<String, String> headers = {
      'User-Agent': 'Dart-App',
      'Accept': 'application/json',
    };
    
    print('Carregando utilizadores...\n');
    http.Response response = await http.get(Uri.parse(url), headers: headers);
    
    if (response.statusCode == 200) {
      List<dynamic> jsonData = jsonDecode(response.body);
      List<Map<String, dynamic>> users = [];
      
      for (dynamic item in jsonData) {
        Map<String, dynamic> user = item as Map<String, dynamic>;
        users.add(user);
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

Future<Map<String, dynamic>?> fetchUserDetails(String login) async {
  String url = 'https://api.github.com/users/$login';
  
  try {
    Map<String, String> headers = {
      'User-Agent': 'Dart-App',
      'Accept': 'application/json',
    };
    
    print('\nCarregando detalhes...\n');
    http.Response response = await http.get(Uri.parse(url), headers: headers);
    
    if (response.statusCode == 200) {
      Map<String, dynamic> user = jsonDecode(response.body) as Map<String, dynamic>;
      return user;
    } else {
      throw Exception('Erro ao carregar detalhes: ${response.statusCode}');
    }
  } catch (e) {
    print('Erro na requisição: $e');
    return null;
  }
}
