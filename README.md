# Actividad 3 Flutter

## 1. Dos pantallas con formulario y login

**La app tiene 2 pantallas y la primera incluye un formulario con botón de login y campos de texto.**

Respuesta:

Si, la app tiene una pantalla de login con dos campos de texto y un boton para entrar.

Codigo que lo demuestra:

```dart
class MyApp extends StatelessWidget {
	const MyApp({super.key});

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			debugShowCheckedModeBanner: false,
			title: 'Actividad 3 Flutter',
			theme: AppTheme.theme,
			home: const LoginScreen(),
		);
	}
}
```

```dart
class LoginScreen extends StatefulWidget {
	const LoginScreen({super.key});

	@override
	State<LoginScreen> createState() => _LoginScreenState();
}
```

```dart
StyledTextField(
	controller: _usernameController,
	label: 'Usuario',
	hintText: 'Escribe Usuario',
	prefixIcon: Icons.person_rounded,
	textInputAction: TextInputAction.next,
),
const SizedBox(height: 16),
StyledTextField(
	controller: _passwordController,
	label: 'Contrasena',
	hintText: 'Escribe 12345',
	prefixIcon: Icons.lock_rounded,
	obscureText: _obscurePassword,
	textInputAction: TextInputAction.done,
	onSubmitted: (_) => _attemptLogin(),
	suffixIcon: IconButton(
		onPressed: _togglePasswordVisibility,
		icon: Icon(
			_obscurePassword
					? Icons.visibility_rounded
					: Icons.visibility_off_rounded,
		),
	),
),
```

```dart
SizedBox(
	width: double.infinity,
	child: FilledButton.icon(
		onPressed: _attemptLogin,
		icon: const Icon(Icons.login_rounded),
		label: const Text('Entrar'),
	),
),
```

```dart
TextField(
	controller: controller,
	obscureText: obscureText,
	textInputAction: textInputAction,
	onSubmitted: onSubmitted,
	decoration: InputDecoration(
		hintText: hintText,
		prefixIcon: Icon(prefixIcon),
		suffixIcon: suffixIcon,
	),
),
```

## 2. Acceso solo con credenciales correctas

**La segunda pantalla muestra la bienvenida y solo se abre si el usuario escribe Usuario y 12345.**

Respuesta:

La segunda pantalla solo se abre cuando se escribe Usuario y 12345, y entonces sale el mensaje de bienvenida.

Codigo que lo demuestra:

```dart
void _attemptLogin() {
	FocusScope.of(context).unfocus();

	final username = _usernameController.text.trim();
	final password = _passwordController.text;

	if (username == 'Usuario' && password == '12345') {
		setState(() {
			_errorMessage = null;
		});

		Navigator.of(context).push(
			MaterialPageRoute<void>(
				builder: (_) => CounterScreen(username: username),
			),
		);
		return;
	}

	setState(() {
		_errorMessage = 'Credenciales incorrectas. Prueba con Usuario y 12345.';
	});
}
```

```dart
Text(
	'Bienvenid@, ${widget.username}',
	textAlign: TextAlign.center,
	style: theme.textTheme.headlineMedium,
),
```

## 3. Diseño adaptado al ejemplo

**El diseño sigue la idea del ejemplo, pero con un estilo más moderno y personal.**

Respuesta:

He respetado la idea del ejemplo, pero con un diseño mas moderno y limpio.

Codigo que lo demuestra:

```dart
Text(
	'La imagen del enunciado solo marca la funcionalidad. Aqui mantengo el login y la navegacion, pero con un diseno mas actual.',
	style: theme.textTheme.bodyLarge,
),
```

```dart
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
	),
	child: Column(
		crossAxisAlignment: CrossAxisAlignment.start,
		children: [
			Row(
				children: [
					Container(
						width: 70,
						height: 70,
						child: const Center(
							child: FlutterLogo(size: 34),
						),
					),
					const SizedBox(width: 16),
					Expanded(
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								Text('Bienvenido'),
								Text(
									'Introduce tus datos para acceder al panel del contador.',
								),
							],
						),
					),
				],
			),
		],
	),
),
```

```dart
Container(
	width: double.infinity,
	padding: const EdgeInsets.all(28),
	decoration: BoxDecoration(
		gradient: const LinearGradient(
			colors: [Color(0xFF0F172A), Color(0xFF102A43)],
			begin: Alignment.topLeft,
			end: Alignment.bottomRight,
		),
		borderRadius: BorderRadius.circular(32),
	),
	child: Column(
		children: [
			Text('Contador interactivo'),
			const SizedBox(height: 22),
			Text('$_counter'),
			const SizedBox(height: 24),
			Row(
				children: [
					Expanded(
						child: OutlinedButton.icon(
							onPressed: _decrementCounter,
							icon: const Icon(Icons.remove_rounded),
							label: const Text('Restar'),
						),
					),
					const SizedBox(width: 16),
					Expanded(
						child: FilledButton.icon(
							onPressed: _incrementCounter,
							icon: const Icon(Icons.add_rounded),
							label: const Text('Sumar'),
						),
					),
				],
			),
		],
	),
),
```

## 4. Uso de widgets de diseño

**La interfaz usa widgets de diseño como Column, Row, Container y SizedBox.**

Respuesta:

Si, en la interfaz uso varios widgets de diseño como Column, Row, Container y SizedBox.

Codigo que lo demuestra:

```dart
child: Column(
	crossAxisAlignment: CrossAxisAlignment.start,
	children: [
		Container(
			padding: const EdgeInsets.symmetric(
				horizontal: 14,
				vertical: 8,
			),
			child: const Text('Actividad 3 - Login + Stateful'),
		),
		const SizedBox(height: 20),
		Row(
			children: [
				Container(
					width: 70,
					height: 70,
				),
				const SizedBox(width: 16),
				Expanded(
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Text(
								'Bienvenido',
								style: theme.textTheme.titleLarge,
							),
							const SizedBox(height: 6),
							Text(
								'Introduce tus datos para acceder al panel del contador.',
								style: theme.textTheme.bodyMedium,
							),
						],
					),
				),
			],
		),
	],
),
```

```dart
Row(
	children: [
		Expanded(
			child: OutlinedButton.icon(
				onPressed: _decrementCounter,
				icon: const Icon(Icons.remove_rounded),
				label: const Text('Restar'),
			),
		),
		const SizedBox(width: 16),
		Expanded(
			child: FilledButton.icon(
				onPressed: _incrementCounter,
				icon: const Icon(Icons.add_rounded),
				label: const Text('Sumar'),
			),
		),
	],
),
```

## 5. Uso de StatefulWidget

**La app utiliza StatefulWidget en las pantallas donde cambian datos.**

Respuesta:

Si, uso StatefulWidget tanto en el login como en la pantalla del contador porque hay datos que cambian.

Codigo que lo demuestra:

```dart
class LoginScreen extends StatefulWidget {
	const LoginScreen({super.key});

	@override
	State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
	bool _obscurePassword = true;
	String? _errorMessage;
}
```

```dart
class CounterScreen extends StatefulWidget {
	const CounterScreen({super.key, required this.username});

	final String username;

	@override
	State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
	int _counter = 12;
}
```

## 6. Contador en la segunda pantalla

**La segunda pantalla incluye un contador que sube y baja con sus botones.**

Respuesta:

Si, en la segunda pantalla hay un contador que sube y baja cuando pulso los botones.

Codigo que lo demuestra:

```dart
class _CounterScreenState extends State<CounterScreen> {
	int _counter = 12;

	void _incrementCounter() {
		setState(() {
			_counter++;
		});
	}

	void _decrementCounter() {
		setState(() {
			_counter--;
		});
	}
}
```

```dart
Text(
	'$_counter',
	key: ValueKey(_counter),
	style: theme.textTheme.headlineLarge?.copyWith(
		color: Colors.white,
		fontSize: 58,
		fontWeight: FontWeight.w800,
	),
),
```

```dart
OutlinedButton.icon(
	onPressed: _decrementCounter,
	icon: const Icon(Icons.remove_rounded),
	label: const Text('Restar'),
),

FilledButton.icon(
	onPressed: _incrementCounter,
	icon: const Icon(Icons.add_rounded),
	label: const Text('Sumar'),
),
```
