import 'package:aurafit_app/models/bmi_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bmi_provider.g.dart';

@riverpod
class Bmi extends _$Bmi {
  @override
  BmiData build() => BmiData();

  void updateSex(String sex) {
    state = state.copyWith(sex: sex);
  }

  void updateHeightFt(int heightFt) {
    state = state.copyWith(heightFt: heightFt);
  }

  void updateHeightIn(int heightIn) {
    state = state.copyWith(heightIn: heightIn);
  }

  void updateWeight(double weight) {
    state = state.copyWith(weight: weight);
  }

  void updateAge(int age) {
    state = state.copyWith(age: age);
  }

  double calculateBmi() {
    if (state.totalHeightInches == 0) return 0.0;

    return (state.weight /
            (state.totalHeightInches * state.totalHeightInches)) *
        703;
  }
}
