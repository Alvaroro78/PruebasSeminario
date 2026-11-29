import 'package:material_ui/material_ui.dart';

/// Small card of a suggested contact: photo, name and username.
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
          Text(name, overflow: TextOverflow.ellipsis, maxLines: 1),
          Text(username, overflow: TextOverflow.ellipsis, maxLines: 1),
        ],
      ),
    );
  }
}
