import 'package:aurafit_app/providers/bmi_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ClickableCard extends ConsumerWidget {
  final IconData icon;
  final String sex;

  const ClickableCard({super.key, required this.icon, required this.sex});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedSex = ref.watch(bmiProvider).sex;

    return GestureDetector(
      onTap: () {
        ref.read(bmiProvider.notifier).updateSex(sex);
      },
      child: Card.filled(
        color: selectedSex == sex ? Colors.blue[50] : Colors.white,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 32),
          child: Column(
            children: [
              Icon(icon, size: 48),
              SizedBox(height: 16),
              Text(
                sex,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
