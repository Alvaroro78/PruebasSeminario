import 'package:material_ui/material_ui.dart';

class ContactCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String username;

  const ContactCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 96,
      child: Column(
        children: [
          CircleAvatar(radius: 30, backgroundImage: NetworkImage(imageUrl)),
          SizedBox(height: 8),
          Text(name),
          SizedBox(height: 2),
          Text(username),
        ],
      ),
    );
  }
}
