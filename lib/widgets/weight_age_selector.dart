import 'package:aurafit_app/widgets/text_field_card.dart';
import 'package:flutter/material.dart';

class WeightAgeSelector extends StatelessWidget {
  const WeightAgeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        Expanded(child: TextFieldCard(cardTitle: 'Weight (lbs)')),
        Expanded(child: TextFieldCard(cardTitle: 'Age')),
      ],
    );
  }
}
