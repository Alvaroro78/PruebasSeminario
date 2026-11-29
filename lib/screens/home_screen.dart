// Home screen displaying recent publications
import 'package:material_ui/material_ui.dart';
import 'package:miapp1/components/post_item.dart';

/// Home screen (feed) of the app.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Sample data representing recent publications.
  static const List<Map<String, String>> _posts = [
    {
      'user': 'Ana Torres',
      'text': '¡Emocionada por el nuevo proyecto de IA!',
      'date': '2024-09-12',
    },
    {
      'user': 'Luis García',
      'text': 'Hoy completé el curso de Flutter, ¡muy útil!',
      'date': '2024-09-10',
    },
    {
      'user': 'María Pérez',
      'text': 'Busco colaborador para proyecto de datos abiertos.',
      'date': '2024-09-08',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: _posts.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final post = _posts[index];
            return PostItem(
              userName: post['user']!,
              text: post['text']!,
              date: post['date']!,
            );
          },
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
