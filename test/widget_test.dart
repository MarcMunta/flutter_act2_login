import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_act2_login/main.dart';

void main() {
  Future<void> waitForSplash(WidgetTester tester) async {
    // Avanza el tiempo simulado hasta completar el splash con delay.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  }

  testWidgets('valida el formato del password antes de iniciar sesion', (
    WidgetTester tester,
  ) async {
    // Monta la app completa para testear flujo real de UI.
    await tester.pumpWidget(const MyApp());
    await waitForSplash(tester);

    // Introduce credenciales con password invalido por longitud.
    await tester.enterText(find.byType(TextFormField).at(0), 'user');
    await tester.enterText(find.byType(TextFormField).at(1), 'abc');

    // Ejecuta intento de login para disparar validaciones del Form.
    await tester.ensureVisible(find.text('Acceder'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Acceder'));
    await tester.pumpAndSettle();

    // Verifica que se muestra error y no navega a la lista.
    expect(
      find.text('La contrasena debe tener al menos 7 caracteres.'),
      findsOneWidget,
    );
    expect(find.textContaining('Hola,'), findsNothing);
  });

  testWidgets(
    'muestra error si las credenciales son validas pero incorrectas',
    (WidgetTester tester) async {
      // Construye app para validar autenticacion negativa.
      await tester.pumpWidget(const MyApp());
      await waitForSplash(tester);

      await tester.enterText(find.byType(TextFormField).at(0), 'user');
      await tester.enterText(find.byType(TextFormField).at(1), 'pass6789');

      // Intenta login con formato correcto pero password incorrecto.
      await tester.ensureVisible(find.text('Acceder'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Acceder'));
      await tester.pumpAndSettle();

      // Debe mostrar mensaje de credenciales y permanecer en login.
      expect(
        find.text('Credenciales incorrectas. Usa user / pass12345.'),
        findsOneWidget,
      );
      expect(find.text('Hola, user'), findsNothing);
    },
  );

  testWidgets('permite entrar y abrir el detalle de una ciudad', (
    WidgetTester tester,
  ) async {
    // Valida camino feliz completo: login, lista y detalle.
    await tester.pumpWidget(const MyApp());
    await waitForSplash(tester);

    await tester.enterText(find.byType(TextFormField).at(0), 'user');
    await tester.enterText(find.byType(TextFormField).at(1), 'pass12345');

    // Realiza login valido.
    await tester.ensureVisible(find.text('Acceder'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Acceder'));
    await tester.pumpAndSettle();

    expect(find.text('Hola, user'), findsOneWidget);
    expect(find.text('Delhi'), findsWidgets);
    expect(find.text('London'), findsWidgets);

    // Abre detalle de una ciudad y comprueba contenido esperado.
    await tester.ensureVisible(find.text('Delhi').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delhi').first);
    await tester.pumpAndSettle();

    expect(find.text('Puntos destacados'), findsOneWidget);
    expect(find.text('Fuerte Rojo y Jama Masjid'), findsOneWidget);
    expect(find.text('Dialogo de ejemplo'), findsOneWidget);
    expect(find.text('Sesion iniciada para user.'), findsOneWidget);
  });

  testWidgets(
    'elimina una ciudad solo de la sesion actual y vuelve a la lista',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await waitForSplash(tester);

      await tester.enterText(find.byType(TextFormField).at(0), 'user');
      await tester.enterText(find.byType(TextFormField).at(1), 'pass12345');

      await tester.ensureVisible(find.text('Acceder'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Acceder'));
      await tester.pumpAndSettle();

      expect(find.text('Delhi'), findsWidgets);

      await tester.ensureVisible(find.text('Delhi').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delhi').first);
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Eliminar ciudad'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Eliminar ciudad'));
      await tester.pumpAndSettle();

      expect(find.text('Hola, user'), findsOneWidget);
      expect(find.text('Delhi'), findsNothing);
      expect(find.text('London'), findsWidgets);
    },
  );
}
