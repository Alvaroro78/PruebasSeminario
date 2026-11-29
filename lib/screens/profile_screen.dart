import 'package:material_ui/material_ui.dart';
import 'package:miapp1/components/primary_button.dart';
import 'package:miapp1/components/secondary_button.dart';
import 'package:miapp1/components/contact_card.dart';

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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.indigo),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mariana Valenzuela',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text('Diseñadora de Producto'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                height: 160,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Image.network(
                  'https://picsum.photos/400',
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),

              // Dos botones del mismo ancho
              const Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: PrimaryButton(
                      label: 'Seguir',
                      icon: Icons.person_add,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: SecondaryButton(label: 'Mensaje', icon: Icons.chat),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              const Text('Miembro desde 2024', textAlign: TextAlign.center),

              const SizedBox(height: 24),
              const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ContactCard(
                      imageUrl: 'https://picsum.photos/400',
                      name: 'Mariana Valenzuela',
                      username: '@marianav',
                    ),
                    SizedBox(width: 12),
                    ContactCard(
                      imageUrl: 'https://picsum.photos/401',
                      name: 'Ana',
                      username: '@ana',
                    ),
                    SizedBox(width: 12),
                    ContactCard(
                      imageUrl: 'https://picsum.photos/402',
                      name: 'Javier Montes',
                      username: '@javim',
                    ),
                    SizedBox(width: 12),
                    ContactCard(
                      imageUrl: 'https://picsum.photos/403',
                      name: 'Laura Gómez',
                      username: '@laurag',
                    ),
                    SizedBox(width: 12),
                    ContactCard(
                      imageUrl: 'https://picsum.photos/404',
                      name: 'Pedro Ruiz',
                      username: '@pedror',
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
