import 'package:material_ui/material_ui.dart';

/// Profile of a person.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Perfil'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              print('Ajustes');
            },
            icon: const Icon(Icons.settings),
          ),
          IconButton(
            onPressed: () {
              print('Más');
            },
            icon: const Icon(Icons.more_vert),
          ),
        ],
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: const SafeArea(child: Center(child: Text('Contenido'))),
    );
  }
}
