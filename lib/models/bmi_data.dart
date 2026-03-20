import 'package:flutter/material.dart';

class BmiData {
  final String sex;
  final int heightFt;
  final int heightIn;
  final double weight;
  final int age;

  BmiData({
    this.sex = 'MALE',
    this.heightFt = 5,
    this.heightIn = 0,
    this.weight = 0,
    this.age = 25,
  });

  int get heightInCm => (((heightFt * 12) + heightIn) * 2.54).round();

  int get totalHeightInches => (heightFt * 12) + heightIn;

  BmiData copyWith({
    String? sex,
    int? heightFt,
    int? heightIn,
    double? weight,
    int? age,
  }) {
    return BmiData(
      sex: sex ?? this.sex,
      heightFt: heightFt ?? this.heightFt,
      heightIn: heightIn ?? this.heightIn,
      weight: weight ?? this.weight,
      age: age ?? this.age,
    );
  }
}

extension BmiCategoryX on double {
  String get bmiCategory {
    if (this < 18.5) return 'Underweight';
    if (this < 25.0) return 'Healthy';
    if (this < 30.0) return 'Overweight';
    return 'Obese';
  }

  String get bmiDescription {
    if (this < 18.5) {
      return 'Your BMI is below the healthy range. Consider consulting with a healthcare provider about your nutritional needs.';
    } else if (this < 25.0) {
      return 'A BMI of 18.5 - 24.9 indicates that you’re in a good place. Keep up your healthy habits!';
    } else if (this < 30.0) {
      return 'Your BMI is slightly above the healthy range. Focusing on a balanced diet and exercise can help.';
    } else {
      return 'Your BMI is in the obese range. It may be helpful to discuss a wellness plan with a doctor.';
    }
  }

  Color get bmiColor {
    if (this < 18.5) return Colors.blue.shade100;
    if (this < 25.0) return Colors.green.shade100;
    if (this < 30.0) return Colors.orange.shade100;
    return Colors.red.shade100;
  }
}
