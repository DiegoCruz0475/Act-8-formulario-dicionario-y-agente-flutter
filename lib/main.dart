import 'package:flutter/material.dart';
import 'inicio.dart';
import 'capturacasas.dart';
import 'vercasas.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Datos de Casa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Roboto',
      ),
      // Ruta inicial asignable a inicio.dart
      initialRoute: '/',
      routes: {
        '/': (context) => InicioScreen(),
        '/captura': (context) => CapturaCasasScreen(),
        '/ver': (context) => VerCasasScreen(),
      },
    );
  }
}
