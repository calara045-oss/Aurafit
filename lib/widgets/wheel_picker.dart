import 'package:aurafit_app/providers/bmi_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WheelPicker extends ConsumerStatefulWidget {
  final String ftOrIn;
  const WheelPicker({super.key, required this.ftOrIn});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _WheelPickerState();
}

class _WheelPickerState extends ConsumerState<WheelPicker> {
  late FixedExtentScrollController _controller;

  @override
  void initState() {
    super.initState();
    final initalState = ref.read(bmiProvider);
    int initalItem = widget.ftOrIn == 'ft'
        ? initalState.heightFt - 1
        : initalState.heightIn;
    _controller = FixedExtentScrollController(initialItem: initalItem);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isFt = widget.ftOrIn == 'ft';
    final itemCount = isFt ? 8 : 12;
    final offset = isFt ? 1 : 0;

    return Container(
      height: 200,
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          ListWheelScrollView.useDelegate(
            controller: _controller,
            onSelectedItemChanged: (index) {
              final value = index + offset;
              if (isFt) {
                ref.read(bmiProvider.notifier).updateHeightFt(value);
                return;
              }
              ref.read(bmiProvider.notifier).updateHeightIn(value);
            },
            overAndUnderCenterOpacity: 0.4,
            itemExtent: 50,
            perspective: 0.005,
            diameterRatio: 1.2,
            useMagnifier: true,
            magnification: 1.2,
            physics: FixedExtentScrollPhysics(),
            childDelegate: ListWheelChildBuilderDelegate(
              childCount: itemCount,
              builder: (context, index) => Center(
                child: Text(
                  '${index + offset}',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          IgnorePointer(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: double.infinity,
                  height: 2,
                  color: Colors.blue,
                ),
                SizedBox(height: 50),
                Container(
                  width: double.infinity,
                  height: 2,
                  color: Colors.blue,
                ),
              ],
            ),
          ),
          Positioned(
            right: 0,
            bottom: 88,
            child: Text(
              widget.ftOrIn,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
