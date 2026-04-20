import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final senha = TextEditingController();

  String erro = '';

  Future<void> login() async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.text.trim(),
        password: senha.text.trim(),
      );

      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      setState(() {
        erro = "Email ou senha inválidos";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Text("LOGIN", style: TextStyle(fontSize: 22)),

              TextField(
                controller: email,
                decoration: InputDecoration(labelText: "Email"),
              ),

              TextField(
                controller: senha,
                obscureText: true,
                decoration: InputDecoration(labelText: "Senha"),
              ),

              SizedBox(height: 10),

              if (erro.isNotEmpty)
                Text(erro, style: TextStyle(color: Colors.red)),

              SizedBox(height: 10),

              ElevatedButton(
                onPressed: login,
                child: Text("Entrar"),
              ),

              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/cadastro');
                },
                child: Text("Criar conta"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}