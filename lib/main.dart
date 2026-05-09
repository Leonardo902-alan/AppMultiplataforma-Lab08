import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (_) => const LoginScreen(),
        '/menu': (_) => const MenuScreen(),
        '/registro': (_) => const RegistroScreen(),
        '/listado': (_) => const ListadoScreen(),
        '/profile': (_) => const ProfileScreen(),
      },
    );
  }
}

// ── WIDGETS COMUNES ──────────────────────────────────────────
Widget _campo(String label, TextEditingController c, {bool num = false}) =>
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: c,
        keyboardType: num ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: const UnderlineInputBorder(),
        ),
      ),
    );

ElevatedButton _boton(String texto, VoidCallback fn) => ElevatedButton(
  onPressed: fn,
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFF2196F3),
    foregroundColor: Colors.white,
    minimumSize: const Size(double.infinity, 48),
  ),
  child: Text(texto, style: const TextStyle(fontWeight: FontWeight.bold)),
);

// ── 1. LOGIN ─────────────────────────────────────────────────
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final email = TextEditingController();
    final pass = TextEditingController();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'LOGIN',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            _campo('Email', email),
            _campo('Password', pass),
            const SizedBox(height: 24),
            _boton(
              'LOGIN',
              () => Navigator.pushReplacementNamed(context, '/menu'),
            ),
          ],
        ),
      ),
    );
  }
}

// ── 2. MENÚ ───────────────────────────────────────────────────
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MENÚ')),
      body: ListView(
        children: [
          _opcion(context, 'Registro Producto', Icons.add_box, '/registro'),
          _opcion(context, 'Listado Productos', Icons.list, '/listado'),
          _opcion(context, 'Profile', Icons.person, '/profile'),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () => Navigator.pushReplacementNamed(context, '/'),
          ),
        ],
      ),
    );
  }

  ListTile _opcion(
    BuildContext ctx,
    String titulo,
    IconData icon,
    String ruta,
  ) => ListTile(
    leading: Icon(icon, color: const Color(0xFF2196F3)),
    title: Text(titulo, style: const TextStyle(fontSize: 17)),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => Navigator.pushNamed(ctx, ruta),
  );
}

// ── 3. REGISTRO PRODUCTO (5 campos) ──────────────────────────
class RegistroScreen extends StatelessWidget {
  const RegistroScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final nombre = TextEditingController();
    final codigo = TextEditingController();
    final precio = TextEditingController();
    final stock = TextEditingController();
    final categoria = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Registro Producto')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _campo('Nombre', nombre),
            _campo('Código', codigo),
            _campo('Precio', precio, num: true),
            _campo('Stock', stock, num: true),
            _campo('Categoría', categoria),
            const SizedBox(height: 24),
            _boton('GUARDAR', () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Producto guardado')),
              );
              Navigator.pop(context);
            }),
          ],
        ),
      ),
    );
  }
}

// ── 4. LISTADO PRODUCTOS ──────────────────────────────────────
class ListadoScreen extends StatelessWidget {
  const ListadoScreen({super.key});

  static const _productos = [
    ('Leche', 'S/ 3.50'),
    ('Pan', 'S/ 1.00'),
    ('Arroz', 'S/ 5.00'),
    ('Azúcar', 'S/ 4.00'),
    ('Aceite', 'S/ 8.00'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Listado Productos')),
      body: ListView.separated(
        itemCount: _productos.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (_, i) => ListTile(
          title: Text(_productos[i].$1),
          trailing: Text(
            _productos[i].$2,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ),
    );
  }
}

// ── 5. PROFILE ────────────────────────────────────────────────
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    const datos = [
      ('Nombres', 'Juan Carlos'),
      ('Apellidos', 'García López'),
      ('Fecha nacimiento', '15/03/1995'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: datos
              .map(
                (d) => Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(
                      d.$1,
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    subtitle: Text(
                      d.$2,
                      style: const TextStyle(fontSize: 18, color: Colors.black),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
