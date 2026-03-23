import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_act2_login/main.dart';

void main() {
  testWidgets('valida el formato del password antes de iniciar sesion', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextFormField).at(0), 'user');
    await tester.enterText(find.byType(TextFormField).at(1), 'abc');

    await tester.ensureVisible(find.text('Acceder'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Acceder'));
    await tester.pumpAndSettle();

    expect(
      find.text('La contrasena debe tener al menos 7 caracteres.'),
      findsOneWidget,
    );
    expect(find.textContaining('Hola,'), findsNothing);
  });

  testWidgets(
    'muestra error si las credenciales son validas pero incorrectas',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.enterText(find.byType(TextFormField).at(0), 'user');
      await tester.enterText(find.byType(TextFormField).at(1), 'pass6789');

      await tester.ensureVisible(find.text('Acceder'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Acceder'));
      await tester.pumpAndSettle();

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
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextFormField).at(0), 'user');
    await tester.enterText(find.byType(TextFormField).at(1), 'pass12345');

    await tester.ensureVisible(find.text('Acceder'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Acceder'));
    await tester.pumpAndSettle();

    expect(find.text('Hola, user'), findsOneWidget);
    expect(find.text('Delhi'), findsWidgets);
    expect(find.text('London'), findsWidgets);

    await tester.ensureVisible(find.text('Delhi').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delhi').first);
    await tester.pumpAndSettle();

    expect(find.text('Puntos destacados'), findsOneWidget);
    expect(find.text('Fuerte Rojo y Jama Masjid'), findsOneWidget);
  });
}
