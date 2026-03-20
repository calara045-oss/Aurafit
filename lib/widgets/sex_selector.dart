import 'package:aurafit_app/widgets/clickable_card.dart';
import 'package:flutter/material.dart';

class SexSelector extends StatelessWidget {
  const SexSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        Expanded(
          child: ClickableCard(icon: Icons.male, sex: 'MALE'),
        ),
        Expanded(
          child: ClickableCard(icon: Icons.female, sex: 'FEMALE'),
        ),
      ],
    );
  }
}
