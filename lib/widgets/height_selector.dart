import 'package:aurafit_app/providers/bmi_provider.dart';
import 'package:aurafit_app/widgets/wheel_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HeightSelector extends ConsumerWidget {
  const HeightSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(bmiProvider);
    final heightInCm = provider.heightInCm;
    final heightFt = provider.heightFt;
    final heightIn = provider.heightIn;

    return Card.filled(
      color: Colors.white,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 32),
        child: Column(
          children: [
            Text(
              'Height (inch)',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Row(
              spacing: 16,
              children: [
                Expanded(child: WheelPicker(ftOrIn: 'ft')),
                Expanded(child: WheelPicker(ftOrIn: 'in')),
              ],
            ),
            SizedBox(height: 16),
            Text(
              '$heightFt feet $heightIn inches ($heightInCm cm)',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
