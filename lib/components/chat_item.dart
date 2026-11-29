import 'package:material_ui/material_ui.dart';

/// Chat row: photo, name, time, last message and read icon.
class ChatItem extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String time;
  final String message;

  const ChatItem({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.time,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 28, backgroundImage: NetworkImage(imageUrl)),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name),
              SizedBox(height: 2),
              Text(message, maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
        Column(
          children: [
            Text(time),
            SizedBox(height: 2),
            Icon(Icons.done_all, color: Colors.indigo, size: 18),
          ],
        ),
      ],
    );
  }
}
