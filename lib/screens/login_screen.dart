import 'package:flutter/material.dart';

import '../data/city_data.dart';
import '../theme/app_colors.dart';
import '../widgets/background_decorations.dart';
import '../widgets/styled_text_field.dart';
import 'city_list_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>(); // Estado del formulario y validacion.
  final _usernameController = TextEditingController(); // Controla el input usuario.
  final _passwordController = TextEditingController(); // Controla el input password.
  bool _obscurePassword = true; // Alterna ocultar/mostrar la contrasena.
  String? _errorMessage; // Mensaje de error visible en pantalla.

  @override
  void dispose() {
    // Libera recursos de los TextEditingController.
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _attemptLogin() {
    // Cierra teclado para mejorar UX antes de validar.
    FocusScope.of(context).unfocus();

    // Lee credenciales ingresadas por el usuario.
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    setState(() {
      _errorMessage = null; // Limpia errores previos.
    });

    // Ejecuta validadores declarados en cada campo del Form.
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Permite acceso solo con credenciales demo definidas.
    if (username == 'user' && password == 'pass12345') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => CityListScreen(username: username), // Pasa el usuario a la siguiente pantalla.
        ),
      );
      return;
    }

    setState(() {
      // Feedback inmediato si usuario/password no coinciden.
      _errorMessage = 'Credenciales incorrectas. Usa user / pass12345.';
    });
  }

  void _togglePasswordVisibility() {
    setState(() {
      // Alterna visibilidad del password en el campo.
      _obscurePassword = !_obscurePassword;
    });
  }

  String? _validateUsername(String? value) {
    // Evita continuar con usuario vacio.
    if (value == null || value.trim().isEmpty) {
      return 'Introduce un nombre de usuario.';
    }

    return null;
  }

  String? _validatePassword(String? value) {
    final password = value ?? '';

    // Requiere que el campo no este vacio.
    if (password.isEmpty) {
      return 'Introduce una contrasena.';
    }
    // Enforce longitud minima basica.
    if (password.length < 7) {
      return 'La contrasena debe tener al menos 7 caracteres.';
    }
    // Exige combinacion de letras y numeros.
    if (!RegExp(r'[A-Za-z]').hasMatch(password) ||
        !RegExp(r'\d').hasMatch(password)) {
      return 'La contrasena debe incluir letras y numeros.';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Pantalla de login con fondo decorativo y tarjeta de formulario.
    return Scaffold(
      body: Stack(
        children: [
          const BackgroundDecorations(),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.75),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.7),
                          ),
                        ),
                        child: const Text(
                          'Actividad 4 - Login + Hero',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Accede al panel y explora ciudades destacadas.',
                        style: theme.textTheme.headlineLarge,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'El formulario usa Form, valida el password y despues abre una lista '
                        'de ciudades con navegacion a detalle.',
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 28),
                      Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(32),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.10),
                              blurRadius: 40,
                              offset: const Offset(0, 20),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.95),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 70,
                                  height: 70,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        AppColors.primary,
                                        AppColors.secondary,
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(22),
                                  ),
                                  child: const Center(
                                    child: FlutterLogo(size: 34),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Bienvenido',
                                        style: theme.textTheme.titleLarge,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        'Usuario demo: user\nPassword demo: pass12345',
                                        style: theme.textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 28),
                            Form(
                              key: _formKey, // Conecta validacion de todos los campos.
                              child: Column(
                                children: [
                                  StyledTextField(
                                    controller: _usernameController,
                                    label: 'Usuario',
                                    hintText: 'Escribe user',
                                    prefixIcon: Icons.person_rounded,
                                    validator: _validateUsername,
                                    textInputAction: TextInputAction.next,
                                  ),
                                  const SizedBox(height: 16),
                                  StyledTextField(
                                    controller: _passwordController,
                                    label: 'Contrasena',
                                    hintText: 'Escribe pass12345',
                                    prefixIcon: Icons.lock_rounded,
                                    obscureText: _obscurePassword,
                                    validator: _validatePassword,
                                    textInputAction: TextInputAction.done,
                                    onFieldSubmitted: (_) => _attemptLogin(),
                                    suffixIcon: IconButton(
                                      onPressed: _togglePasswordVisibility,
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_rounded
                                            : Icons.visibility_off_rounded,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 14),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 220), // Anima entrada/salida del error.
                              child: _errorMessage == null
                                  ? const SizedBox.shrink()
                                  : Container(
                                      key: ValueKey(_errorMessage),
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: Colors.red.shade50,
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                          color: Colors.red.shade100,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.info_rounded,
                                            color: Colors.red.shade400,
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              _errorMessage!,
                                              style: TextStyle(
                                                color: Colors.red.shade700,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                            ),
                            const SizedBox(height: 18),
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton.icon(
                                onPressed: _attemptLogin,
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 18,
                                  ),
                                  backgroundColor: AppColors.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                                icon: const Icon(Icons.login_rounded),
                                label: const Text(
                                  'Acceder',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: const Color(0xFFF8FAFC),
                                border: Border.all(
                                  color: Colors.blueGrey.shade50,
                                ),
                              ),
                              child: const Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.assignment_rounded,
                                    color: AppColors.accent,
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      'Requisitos cubiertos\nFormulario con Form\nPassword con letras y numeros\nPaso del usuario a la siguiente pantalla',
                                      style: TextStyle(
                                        color: AppColors.text,
                                        fontWeight: FontWeight.w600,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              'Ciudades preparadas: ${CityData.cities.length}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
