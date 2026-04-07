# INFORME FINAL - ACTIVIDAD 4 FLUTTER

## 1. Datos de entrega
- Actividad: Login + Lista de ciudades + Detalle con Hero
- Repositorio: flutter_act2_login

## 2. Objetivo

Objetivo general:

Desarrollar una aplicacion Flutter con autenticacion basica mediante formulario, validaciones de entrada y navegacion entre pantallas, aplicando buenas practicas de estructura, reutilizacion de widgets y presentacion visual.

Objetivos especificos:

1. Implementar un formulario de login con validacion de usuario y contrasena.
2. Restringir el acceso a la segunda pantalla usando credenciales correctas.
3. Mostrar una lista de ciudades y abrir una pantalla de detalle por cada una.
4. Aplicar un tema global para mantener consistencia visual.
5. Verificar el flujo principal con pruebas de widgets.

## 3. Alcance del trabajo

El trabajo realizado incluye:

1. Pantalla de login con `Form`, validadores y feedback visual de errores.
2. Pantalla de listado de ciudades con tarjetas personalizadas.
3. Pantalla de detalle de ciudad con carga por identificador.
4. Animacion Hero entre lista y detalle.
5. Organizacion por capas: `screens`, `widgets`, `models`, `data`, `theme`.
6. Pruebas automatizadas para validacion y navegacion.

## 4. Arquitectura del proyecto

```text
lib/
  main.dart
  app.dart
  screens/
    login_screen.dart
    city_list_screen.dart
    city_detail_screen.dart
  widgets/
    styled_text_field.dart
    city_card.dart
    city_hero_image.dart
    background_decorations.dart
  models/
    city.dart
  data/
    city_data.dart
  theme/
    app_theme.dart
    app_colors.dart

test/
  widget_test.dart
```

Responsabilidades principales:

1. `main.dart`: punto de entrada de la app.
2. `app.dart`: configuracion global de `MaterialApp`, tema y pantalla inicial.
3. `login_screen.dart`: validacion del formulario y control de acceso.
4. `city_list_screen.dart`: listado de elementos y navegacion a detalle.
5. `city_detail_screen.dart`: presentacion de informacion detallada.
6. `city.dart` y `city_data.dart`: modelo y fuente de datos.
7. `app_theme.dart` y `app_colors.dart`: consistencia visual global.

## 5. Desarrollo tecnico y explicacion breve del codigo

### 5.1 Inicio de la aplicacion

```dart
void main() {
  runApp(const MyApp());
}
```

Explicacion breve:

- Inicia el arbol de widgets y monta la aplicacion principal.

### 5.2 Configuracion global

```dart
return MaterialApp(
  debugShowCheckedModeBanner: false,
  title: 'Actividad 4 Flutter',
  theme: AppTheme.theme,
  home: const LoginScreen(),
);
```

Explicacion breve:

- Define tema compartido, titulo y pantalla inicial.

### 5.3 Validacion y autenticacion en login

```dart
if (!_formKey.currentState!.validate()) {
  return;
}

if (username == 'user' && password == 'pass12345') {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => CityListScreen(username: username),
    ),
  );
  return;
}

setState(() {
  _errorMessage = 'Credenciales incorrectas. Usa user / pass12345.';
});
```

Explicacion breve:

1. Se validan primero todos los campos del formulario.
2. Si las credenciales son correctas, navega a la lista.
3. Si no coinciden, muestra mensaje de error.

Credenciales demo:

- Usuario: `user`
- Contrasena: `pass12345`

### 5.4 Navegacion lista -> detalle

```dart
void _openCity(BuildContext context, String cityId) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => CityDetailScreen(cityId: cityId),
    ),
  );
}
```

Explicacion breve:

- Se pasa el `id` de la ciudad seleccionada para cargar sus datos en detalle.

### 5.5 Carga por identificador y Hero

```dart
final city = CityData.byId(cityId);
```

```dart
return Hero(
  tag: 'city-${city.id}',
  child: ...,
);
```

Explicacion breve:

1. `byId` recupera la ciudad correcta desde los datos estaticos.
2. `Hero` genera la transicion visual fluida entre lista y detalle.

## 6. Evidencias de ejecucion

1. Pruebas automatizadas ejecutadas con:

```bash
flutter test
```

Resultado:

- 3 tests completados correctamente.

2. Ejecucion funcional confirmada en Web:

```bash
flutter run -d chrome
```

3. Estado de emuladores en este entorno:

- Android Emulator no disponible por falta de Android SDK/AVD configurado.
- iOS Simulator no disponible en Windows (requiere macOS + Xcode).

## 7. Capturas de pantalla (evidencias)

Ubicacion esperada para imagenes:

```text
docs/screenshots/
  01-login.png
  02-login-error.png
  03-lista-ciudades.png
  04-detalle-ciudad.png
```

Vista previa en el documento:

![Login](docs/screenshots/01-login.png)
![Login con error](docs/screenshots/02-login-error.png)
![Lista de ciudades](docs/screenshots/03-lista-ciudades.png)
![Detalle de ciudad](docs/screenshots/04-detalle-ciudad.png)

## 8. Conclusiones

1. Se cumplieron los objetivos funcionales del ejercicio: login, validacion, acceso controlado y navegacion por pantallas.
2. La separacion por capas facilita el mantenimiento y la escalabilidad del proyecto.
3. El uso de widgets reutilizables reduce duplicacion y mejora la consistencia del codigo.
4. La validacion mediante pruebas de widgets aporta confiabilidad sobre el flujo principal.
5. Como mejora futura, se recomienda integrar autenticacion real con backend y almacenamiento seguro de sesion.
