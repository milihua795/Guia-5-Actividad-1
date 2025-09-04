import 'package:flutter/material.dart';

class LoginData {
  String username = '';
  String password = '';
}

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final LoginData _loginData = LoginData();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Código Flutter',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Código Flutter'),
          backgroundColor: Colors.blueAccent,
        ),
        body: Container(
          // Fondo con gradiente
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFa7d8f0), Color(0xFFf8c8dc)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(30.0),
          child: Center(
            child: SingleChildScrollView(
              child: Formulario(
                formKey: _formKey,
                loginData: _loginData,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Formulario extends StatelessWidget {
  const Formulario({
    Key? key,
    required GlobalKey<FormState> formKey,
    required LoginData loginData,
  })  : _formKey = formKey,
        _loginData = loginData,
        super(key: key);

  final GlobalKey<FormState> _formKey;
  final LoginData _loginData;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Campo Usuario
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            validator: (String? inValue) {
              if (inValue == null || inValue.isEmpty) {
                return 'Introduce nombre de usuario';
              }
              return null;
            },
            onSaved: (String? inValue) {
              _loginData.username = inValue ?? '';
            },
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.person),
              hintText: 'none@none.com',
              labelText: 'Usuario (eMail)',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Campo Contraseña
          TextFormField(
            obscureText: true,
            validator: (String? inValue) {
              if (inValue == null || inValue.length < 10) {
                return 'La contraseña debe tener al menos 10 caracteres';
              }
              return null;
            },
            onSaved: (String? inValue) {
              _loginData.password = inValue ?? '';
            },
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.lock),
              hintText: 'Contraseña',
              labelText: 'Contraseña',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 30),

          //  Botón estilizado
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Acceso',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  _formKey.currentState!.save();
                  print('Usuario: ${_loginData.username}');
                  print('Contraseña: ${_loginData.password}');
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
