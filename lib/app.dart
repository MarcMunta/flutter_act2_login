import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Configuracion global de navegacion, tema y pantalla inicial.
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Actividad 4 Flutter',
      theme: AppTheme.theme, // Aplica estilos compartidos a toda la app.
      home: const LoginScreen(), // Primer flujo que ve el usuario.
    );
  }
}
