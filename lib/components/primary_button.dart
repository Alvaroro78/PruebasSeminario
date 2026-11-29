import 'package:material_ui/material_ui.dart';

/// Main action button, with an icon and a label.
class PrimaryButton extends StatelessWidget {
  final String label;
  final IconData icon;

  const PrimaryButton({super.key, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => print('hola'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Icon(icon), SizedBox(width: 8), Text(label)],
      ),
    );
  }
}
