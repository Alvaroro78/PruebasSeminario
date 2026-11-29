import 'package:material_ui/material_ui.dart';

/// Title of a section, with a link on the right.
class SectionHeader extends StatelessWidget {
  final String title;
  final String actionLabel;

  const SectionHeader({
    super.key,
    required this.title,
    required this.actionLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        TextButton(
          onPressed: () {
            print(actionLabel);
          },
          child: Text(actionLabel),
        ),
      ],
    );
  }
}
