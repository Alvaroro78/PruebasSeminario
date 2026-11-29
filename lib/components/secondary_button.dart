import 'package:material_ui/material_ui.dart';

/// Secondary action button, outlined, with an icon and a label.
class SecondaryButton extends StatelessWidget {
  final String label;
  final IconData icon;

  const SecondaryButton({super.key, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () => print('chao'),
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.blue,
        side: BorderSide(color: Colors.blue),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Icon(icon), SizedBox(width: 8), Text(label)],
      ),
    );
  }
}
