import 'package:material_ui/material_ui.dart';
import 'package:miapp1/components/section_header.dart';
import 'package:miapp1/components/chat_item.dart';

/// Header and the latest conversations.
class RecentChatsSection extends StatelessWidget {
  const RecentChatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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
    );
  }
}
