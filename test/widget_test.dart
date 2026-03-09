import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_act2_login/main.dart';

void main() {
  testWidgets('muestra error con credenciales incorrectas', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField).at(0), 'demo');
    await tester.enterText(find.byType(TextField).at(1), '00000');

    await tester.ensureVisible(find.text('Entrar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle();

    expect(
      find.text('Credenciales incorrectas. Prueba con Usuario y 12345.'),
      findsOneWidget,
    );
    expect(find.text('Bienvenid@, Usuario'), findsNothing);
  });

  testWidgets('permite entrar con Usuario y 12345 y usar el contador', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField).at(0), 'Usuario');
    await tester.enterText(find.byType(TextField).at(1), '12345');

    await tester.ensureVisible(find.text('Entrar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle();

    expect(find.text('Bienvenid@, Usuario'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);

    await tester.ensureVisible(find.text('Sumar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sumar'));
    await tester.pumpAndSettle();

    expect(find.text('13'), findsOneWidget);

    await tester.ensureVisible(find.text('Restar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Restar'));
    await tester.pumpAndSettle();

    expect(find.text('12'), findsOneWidget);
  });
}
