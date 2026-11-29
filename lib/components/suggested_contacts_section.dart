import 'package:material_ui/material_ui.dart';
import 'package:miapp1/components/section_header.dart';
import 'package:miapp1/components/contact_card.dart';

/// Header and horizontal row of suggested contacts.
class SuggestedContactsSection extends StatelessWidget {
  const SuggestedContactsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: 'Contactos sugeridos', actionLabel: 'Ver todos'),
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
      ],
    );
  }
}
