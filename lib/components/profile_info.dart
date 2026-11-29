import 'package:material_ui/material_ui.dart';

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
        //No se como poner el borde gris
        CircleAvatar(radius: 50, backgroundImage: NetworkImage(imageUrl)),
        SizedBox(height: 8),
        //No se ponerlo con el style que está en el lab, lo puse con el style del ejemplo en homescren
        Text(
          name,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
        SizedBox(height: 4),
        Text('$username * $role'), //como carajo se hace un punto
        SizedBox(height: 8),
        Text(bio, textAlign: TextAlign.center),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.mail_outline),
            SizedBox(width: 2),
            Text(email),
            SizedBox(width: 4),
            Icon(Icons.location_on_outlined),
            SizedBox(width: 2),
            Text(location),
          ],
        ),
      ],
    );
  }
}
