import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: TextFieldDesafio(),
    );
  }
}

class TextFieldDesafio extends StatefulWidget {
  const TextFieldDesafio({super.key});

  @override
  State<TextFieldDesafio> createState() => _TextFieldDesafioState();
}

class _TextFieldDesafioState extends State<TextFieldDesafio> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Acesso ao Sistema'),
        backgroundColor: Color(0xFF283747),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: Column(
            children: [
              Text(
                "Raphael",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF283747),
                ),
              ),
              SizedBox(height: 12),
              Text(
                "PPDM",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Color(0xFF472837),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  hintText: "Email",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: _passwordController,
                obscureText: obscureText,
                decoration: InputDecoration(
                  hintText: "Senha",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.password),
                  suffix: IconButton(
                    onPressed: () {
                      setState(() {
                        obscureText = !obscureText;
                      });
                    },
                    icon: obscureText
                        ? Icon(Icons.visibility)
                        : Icon(Icons.visibility_off),
                  ),
                ),
              ),
              Spacer(),
              ElevatedButton(onPressed: () {}, child: Text("Entrar")),
            ],
          ),
        ),
      ),
    );
  }
}
