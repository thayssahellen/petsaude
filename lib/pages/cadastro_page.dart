import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CadastroPage extends StatefulWidget {
  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final email = TextEditingController();
  final senha = TextEditingController();

  String msg = '';

  Future<void> cadastrar() async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: senha.text.trim(),
      );

      Navigator.pop(context);
    } catch (e) {
      setState(() {
        msg = "Erro ao criar conta";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cadastro")),
      body: Center(
        child: Container(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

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

              if (msg.isNotEmpty)
                Text(msg, style: TextStyle(color: Colors.red)),

              ElevatedButton(
                onPressed: cadastrar,
                child: Text("Cadastrar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}