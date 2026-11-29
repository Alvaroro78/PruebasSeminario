import 'package:material_ui/material_ui.dart';
import 'package:miapp1/components/stat_card.dart';

/// Row with the posts, followers and following counts.
class StatsRow extends StatelessWidget {
  final String posts;
  final String followers;
  final String following;

  const StatsRow({
    super.key,
    required this.posts,
    required this.followers,
    required this.following,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: StatCard(number: posts, label: 'Publicaciones'),
        ),
        SizedBox(width: 16),
        Expanded(
          child: StatCard(number: followers, label: 'Seguidores'),
        ),
        SizedBox(width: 16),
        Expanded(
          child: StatCard(number: following, label: 'Seguidos'),
        ),
      ],
    );
  }
}
