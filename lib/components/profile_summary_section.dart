import 'package:material_ui/material_ui.dart';
import 'package:miapp1/components/profile_info.dart';
import 'package:miapp1/components/stats_row.dart';

/// Who the person is and their three numbers
class ProfileSummarySection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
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
      ],
    );
  }
}
