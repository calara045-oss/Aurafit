import 'package:aurafit_app/models/bmi_data.dart';
import 'package:aurafit_app/providers/bmi_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ResultCard extends ConsumerWidget {
  const ResultCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    double bmi = ref.watch(bmiProvider.notifier).calculateBmi();

    return Card.filled(
      color: bmi.bmiColor,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 32, horizontal: 20),
        child: Column(
          children: [
            Text('Your BMI is:', style: TextStyle(fontSize: 16)),
            SizedBox(height: 24),
            Text(
              bmi.toStringAsFixed(1),
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              bmi.bmiCategory,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 24),
            Text(bmi.bmiDescription, style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
