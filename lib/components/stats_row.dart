import 'package:material_ui/material_ui.dart';
import 'package:miapp1/components/stat_card.dart';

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
        StatCard(number: posts, label: 'posts'),
        StatCard(number: followers, label: 'followers'),
        StatCard(number: following, label: 'following'),
      ],
    );
  }
}
