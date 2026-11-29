import 'package:material_ui/material_ui.dart';

/// Profile header: photo, name, username, role, bio, email and city.
class ProfileInfo extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String username;
  final String role;
  final String bio;
  final String email;
  final String location;

  const ProfileInfo({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.username,
    required this.role,
    required this.bio,
    required this.email,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 54,
          backgroundColor: Colors.grey.shade200,
          child: CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(imageUrl),
          ),
        ),
        SizedBox(height: 16),
        Text(name, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Text('$username • $role', style: TextStyle(color: Colors.grey)),
        SizedBox(height: 16),
        Text(bio, textAlign: TextAlign.center),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.mail_outline),
            SizedBox(width: 4),
            Text(email),
            SizedBox(width: 8),
            Icon(Icons.location_on_outlined),
            SizedBox(width: 4),
            Text(location),
          ],
        ),
      ],
    );
  }
}
