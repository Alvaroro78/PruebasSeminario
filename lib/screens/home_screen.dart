import 'package:material_ui/material_ui.dart';

/// First screen of the app.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String foto = 'https://picsum.photos/400';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              // ---------- S0011 · Text ----------
              const Text(
                'Hola, Icesi',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              const Text(
                'Seminario de Ingeniería de Software, grupo 1',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 32),

              // ---------- S0012 · Image ----------
              const Text('cover'),
              Image.network(foto, width: 200, height: 100, fit: BoxFit.cover),
              const Text('contain'),
              Image.network(foto, width: 200, height: 100, fit: BoxFit.contain),
              const Text('fill'),
              Image.network(foto, width: 200, height: 100, fit: BoxFit.fill),
              const SizedBox(height: 24),

              const Text('Círculo'),
              ClipOval(
                child: Image.network(
                  foto,
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 24),

              const Text('Asset'),
              Image.asset('assets/image1.jpeg', width: 120),

              const SizedBox(height: 32),

              // ---------- S0013 · Button ----------
              ElevatedButton(
                onPressed: () {
                  print('Guardado');
                },
                child: const Text('Guardar'),
              ),
              OutlinedButton(
                onPressed: () {
                  print('Detalles');
                },
                child: const Text('Ver detalles'),
              ),
              TextButton(
                onPressed: () {
                  print('Cancelado');
                },
                child: const Text('Cancelar'),
              ),
              IconButton(
                onPressed: () {
                  print('Me gusta');
                },
                icon: const Icon(Icons.favorite),
                color: Colors.red,
              ),
              const ElevatedButton(
                onPressed: null,
                child: Text('Deshabilitado'),
              ),

              const SizedBox(height: 32),

              // ---------- S0014 · TextField ----------
              const Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Correo',
                        hintText: 'nombre@icesi.edu.co',
                        prefixIcon: Icon(Icons.mail),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 16),
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Contraseña',
                        prefixIcon: Icon(Icons.lock),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 16),
                    TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Edad',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
