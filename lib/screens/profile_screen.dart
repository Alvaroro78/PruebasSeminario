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
        actions: [
          IconButton(
            onPressed: () {
              print('Ajustes');
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: const Center(child: Text('Contenido')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Nuevo');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
