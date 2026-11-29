import 'package:material_ui/material_ui.dart';
import 'package:miapp1/components/chat_item.dart';
import 'package:miapp1/components/contact_card.dart';
import 'package:miapp1/components/primary_button.dart';
import 'package:miapp1/components/profile_info.dart';
import 'package:miapp1/components/secondary_button.dart';
import 'package:miapp1/components/stats_row.dart';
import 'package:miapp1/components/stat_card.dart';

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
              // ---------- S0016 · Column ----------
              // crossAxisAlignment.start: todo pegado a la izquierda
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ana Torres',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text('Estudiante'),
                  Text('Cali, Colombia'),
                ],
              ),
              const SizedBox(height: 24),

              // mainAxisAlignment necesita un alto fijo para notarse
              const SizedBox(
                height: 200,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text('Arriba'), Text('En medio'), Text('Abajo')],
                ),
              ),
              const SizedBox(height: 32),

              // ---------- S0017 · Row ----------
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star),
                  SizedBox(width: 4),
                  Text('4.8'),
                  SizedBox(width: 8),
                  Text('(120 reseñas)'),
                ],
              ),
              const SizedBox(height: 24),

              // Fila de chat: Row con un icono y una Column de dos textos
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.account_circle, size: 48),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ana Torres',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text('Nos vemos mañana en clase'),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // ---------- S0015 · StatelessWidget ----------
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  StatCard(number: '128', label: 'Publicaciones'),
                  StatCard(number: '2.4k', label: 'Seguidores'),
                  StatCard(number: '310', label: 'Seguidos'),
                ],
              ),
              const SizedBox(height: 32),

              // Primary Button
              const PrimaryButton(label: 'aaa', icon: Icons.login),
              const SizedBox(height: 4),
              const PrimaryButton(label: 'aaa', icon: Icons.flag),
              const SizedBox(height: 32),

              //Secondary Button
              const SecondaryButton(label: 'aaa', icon: Icons.person_add),
              const SizedBox(height: 4),
              const SecondaryButton(label: 'aaa', icon: Icons.flag),
              const SizedBox(height: 32),

              //Stats Row
              const StatsRow(posts: '0', followers: '0', following: '0'),
              const SizedBox(height: 32),

              //Chat Item
              const ChatItem(
                imageUrl: 'https://picsum.photos/400',
                name: 'aaa',
                time: 'aaa',
                message: 'aaa',
              ),
              const SizedBox(height: 32),

              //Profile Info
              const ProfileInfo(
                imageUrl: 'https://picsum.photos/400',
                name: 'aaa',
                username: 'aaa',
                role: 'aaaa',
                bio: 'aaaa',
                email: 'aaa',
                location: 'tu cama',
              ),
              const SizedBox(height: 32),

              //Contact Card
              const ContactCard(
                imageUrl: 'https://picsum.photos/400',
                name: 'aaa',
                username: 'aaa',
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
