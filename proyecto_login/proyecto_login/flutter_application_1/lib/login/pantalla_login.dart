import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/login/pantalla_inicio.dart';
import 'package:http/http.dart' as http;

class PantallaLogin extends StatefulWidget {
  const PantallaLogin({super.key});

  @override
  _PantallaLoginState createState() => _PantallaLoginState();
}

class _PantallaLoginState extends State<PantallaLogin> {

  TextEditingController correo = TextEditingController();
  TextEditingController password = TextEditingController();

  void mostrarError(String mensaje) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('ERROR'),
          content: Text(mensaje),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Future<void> verificarLogin() async {

    var url = Uri.parse("https://api-prueba-kappa.vercel.app/login");

    var response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json"
      },
      body: jsonEncode({
        "correo": correo.text,
        "contrasenia": password.text
      }),
    );

    if (response.statusCode == 200) {

      var data = json.decode(response.body);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PantallaInicio()
        ),
      );

    } else {

      mostrarError("Datos incorrectos");

    }
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text('Paises de América')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            Image.asset('lib/assets/americaMap.png'),

            SizedBox(height: 20),

            TextField(
              controller: correo,
              decoration: InputDecoration(
                labelText: 'Correo',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: password,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Contraseña',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: verificarLogin,
              child: Text('CONTINUAR')
            ),

          ],
        ),
      ),
    );
  }
}
