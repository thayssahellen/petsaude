import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// Imports das suas páginas
import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'pages/cadastro_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializa o Firebase com as opções do seu projeto
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PetSaúde',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Tela que abre primeiro
      initialRoute: '/login',
      // Mapa de navegação do app
      routes: {
        '/login': (context) =>  LoginPage(),
        '/home': (context) =>  HomePage(),
        '/cadastro': (context) =>  CadastroPage(),
      },
    );
  }
}