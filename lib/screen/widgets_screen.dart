import 'package:aurafit_app/widgets/clickable_card.dart';
import 'package:aurafit_app/widgets/height_selector.dart';
import 'package:aurafit_app/widgets/result_card.dart';
import 'package:aurafit_app/widgets/weight_age_selector.dart';
import 'package:flutter/material.dart';

class WidgetsScreen extends StatelessWidget {
  const WidgetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Widgets'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          Row(
            spacing: 16,
            children: [
              Expanded(
                child: ClickableCard(icon: Icons.male, sex: 'MALE'),
              ),
              Expanded(
                child: ClickableCard(icon: Icons.female, sex: 'FEMALE'),
              ),
            ],
          ),
          HeightSelector(),
          WeightAgeSelector(),
          ResultCard(),
          SizedBox(height: 50),
        ],
      ),
    );
  }
}
