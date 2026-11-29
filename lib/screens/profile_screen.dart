import 'package:material_ui/material_ui.dart';
import 'package:miapp1/components/profile_info.dart';
import 'package:miapp1/components/stats_row.dart';
import 'package:miapp1/components/primary_button.dart';
import 'package:miapp1/components/secondary_button.dart';
import 'package:miapp1/components/section_header.dart';
import 'package:miapp1/components/contact_card.dart';
import 'package:miapp1/components/chat_item.dart';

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
              print('Más');
            },
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: const SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ---------- Bloque 1 · Perfil ----------
              ProfileInfo(
                imageUrl: 'https://picsum.photos/400',
                name: 'Mariana Valenzuela',
                username: '@marianav',
                role: 'Diseñadora de Producto',
                bio: 'Creando experiencias digitales enfocadas en el usuario. Amante del café y del minimalismo.',
                email: 'm.val@estudio.com',
                location: 'Madrid, ES',
              ),
              SizedBox(height: 24),
              StatsRow(posts: '248', followers: '12.4K', following: '180'),

              SizedBox(height: 24),
              // ---------- Bloque 2 · Botones ----------
              PrimaryButton(label: 'Seguir', icon: Icons.person_add),
              SizedBox(height: 12),
              SecondaryButton(label: 'Enviar mensaje', icon: Icons.chat),

              SizedBox(height: 24),
              // ---------- Bloque 3 · Contactos ----------
              SectionHeader(
                title: 'Contactos sugeridos',
                actionLabel: 'Ver todos',
              ),
              SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ContactCard(
                      imageUrl: 'https://picsum.photos/400',
                      name: 'nombre1',
                      username: 'nombre1',
                    ),
                    SizedBox(width: 12),
                    ContactCard(
                      imageUrl: 'https://picsum.photos/401',
                      name: 'nombre2',
                      username: 'nombre2',
                    ),
                    SizedBox(width: 12),
                    ContactCard(
                      imageUrl: 'https://picsum.photos/402',
                      name: 'nombre3',
                      username: 'nombre3',
                    ),
                    SizedBox(width: 12),
                    ContactCard(
                      imageUrl: 'https://picsum.photos/403',
                      name: 'nombre4',
                      username: 'nombre4',
                    ),
                    SizedBox(width: 12),
                    ContactCard(
                      imageUrl: 'https://picsum.photos/404',
                      name: 'nombre5',
                      username: 'nombre5',
                    ),
                    SizedBox(width: 12),
                    ContactCard(
                      imageUrl: 'https://picsum.photos/405',
                      name: 'nombre6',
                      username: 'nombre6',
                    ),
                    SizedBox(width: 12),
                  ],
                ),
              ),

              SizedBox(height: 24),
              // ---------- Bloque 4 · Conversaciones ----------
              SectionHeader(
                title: 'Últimas conversaciones',
                actionLabel: 'Ver todos',
              ),
              SizedBox(height: 12),
              ChatItem(
                imageUrl: 'https://picsum.photos/410',
                name: 'Nombre 1',
                time: '3:48 p.m.',
                message: 'Ya va a empezar',
              ),
              SizedBox(height: 12),
              ChatItem(
                imageUrl: 'https://picsum.photos/411',
                name: 'Nombre 2',
                time: '10:00 a.m.',
                message: 'Gracias',
              ),
              SizedBox(height: 12),
              ChatItem(
                imageUrl: 'https://picsum.photos/412',
                name: 'Nombre 3',
                time: '3:48 p.m.',
                message: '¿Donde estas?',
              ),
              SizedBox(height: 12),
              ChatItem(
                imageUrl: 'https://picsum.photos/413',
                name: 'Nombre 4',
                time: '12:00 a.m.',
                message: 'Ni idea de que poner, DE HECHO NO LEI QUE HABIAN UNOS MODELOS EN EL CHAT LO SIENTO CLAUDE PERDONAME NO SE LEER IGUAL VOY A PONER ESTE EXAGERADAMENTE LARGO PA QUE FUNCIONE LO QUE TIENE QUE FUNCIONAR',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
