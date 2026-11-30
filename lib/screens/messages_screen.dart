import 'package:material_ui/material_ui.dart';
import 'package:miapp1/components/chat_item.dart';

/// Screen displaying the list of conversations.
class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  static const List<Map<String, String>> conversations = [
    {
      'name': 'Ana Torres',
      'imageUrl': 'https://picsum.photos/410',
      'message': '¡Hola! ¿Viste la última publicación sobre Flutter?',
      'time': '10:30 a.m.',
    },
    {
      'name': 'Luis García',
      'imageUrl': 'https://picsum.photos/411',
      'message': 'Gracias por la recomendación del curso.',
      'time': '09:15 a.m.',
    },
    {
      'name': 'María Pérez',
      'imageUrl': 'https://picsum.photos/412',
      'message': 'Me gustaría colaborar en tu proyecto de datos abiertos.',
      'time': 'Ayer',
    },
    {
      'name': 'Carlos Rodríguez',
      'imageUrl': 'https://picsum.photos/413',
      'message': '¿Podemos coordinar una reunión para revisar avances?',
      'time': 'Ayer',
    },
    {
      'name': 'Elena Gómez',
      'imageUrl': 'https://picsum.photos/414',
      'message': 'Perfecto, seguimos en contacto por este medio.',
      'time': '28/11/2026',
    },
    {
      'name': 'David Morales',
      'imageUrl': 'https://picsum.photos/415',
      'message': 'Te compartí los detalles del proyecto a tu correo.',
      'time': '27/11/2026',
    },
    {
      'name': 'Sofía Herrera',
      'imageUrl': 'https://picsum.photos/416',
      'message': 'Hola, ¿cómo estás? Quería consultar sobre tu experiencia.',
      'time': '26/11/2026',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mensajes'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.edit_square)),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 16,
            children: [
              const TextField(
                decoration: InputDecoration(
                  hintText: 'Buscar mensajes...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
              ),
              for (final conversation in conversations)
                ChatItem(
                  imageUrl: conversation['imageUrl']!,
                  name: conversation['name']!,
                  time: conversation['time']!,
                  message: conversation['message']!,
                ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.message),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
