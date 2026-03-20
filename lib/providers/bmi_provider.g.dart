// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bmi_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Bmi)
final bmiProvider = BmiProvider._();

final class BmiProvider extends $NotifierProvider<Bmi, BmiData> {
  BmiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bmiProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bmiHash();

  @$internal
  @override
  Bmi create() => Bmi();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BmiData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BmiData>(value),
    );
  }
}

String _$bmiHash() => r'14ec75ce8afe47a769fa05a4e9f0c6389e844455';

abstract class _$Bmi extends $Notifier<BmiData> {
  BmiData build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<BmiData, BmiData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BmiData, BmiData>,
              BmiData,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
