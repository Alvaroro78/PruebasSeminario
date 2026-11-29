import 'package:material_ui/material_ui.dart';
import 'package:miapp1/components/primary_button.dart';
import 'package:miapp1/components/secondary_button.dart';

/// Follow and message buttons.
class ProfileActionsSection extends StatelessWidget {
  const ProfileActionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        PrimaryButton(label: 'Seguir', icon: Icons.person_add),
        SizedBox(height: 12),
        SecondaryButton(label: 'Enviar mensaje', icon: Icons.chat),
      ],
    );
  }
}
