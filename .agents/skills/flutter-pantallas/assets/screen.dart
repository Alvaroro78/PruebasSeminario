import 'package:material_ui/material_ui.dart';
import 'package:miapp1/components/profile_info.dart';
import 'package:miapp1/components/stats_row.dart';

/// Profile of a person.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 16,
            children: [
              ProfileInfo(
                imageUrl: 'https://picsum.photos/400',
                name: 'Mariana Valenzuela',
                username: '@marianav',
                role: 'Diseñadora de Producto',
                bio: 'Creando experiencias digitales enfocadas en el usuario.',
                email: 'm.val@estudio.com',
                location: 'Cali, CO',
              ),
              StatsRow(posts: '128', followers: '2.4k', following: '310'),
            ],
          ),
        ),
      ),
    );
  }
}
