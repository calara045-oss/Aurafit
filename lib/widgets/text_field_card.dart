import 'package:aurafit_app/providers/bmi_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TextFieldCard extends ConsumerStatefulWidget {
  final String cardTitle;

  const TextFieldCard({super.key, required this.cardTitle});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TextFieldCardState();
}

class _TextFieldCardState extends ConsumerState<TextFieldCard> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final initialState = ref.read(bmiProvider);
    String initialText = widget.cardTitle.contains('Weight')
        ? initialState.weight.toString()
        : initialState.age.toString();

    _controller = TextEditingController(
      text: (initialText == '0.0' || initialText == '0') ? '' : initialText,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card.filled(
      color: Colors.white,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              widget.cardTitle,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _controller,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              onChanged: (value) {
                final numValue = double.tryParse(value) ?? 0.0;
                final notifier = ref.read(bmiProvider.notifier);

                if (widget.cardTitle.contains('Weight')) {
                  notifier.updateWeight(numValue);
                  return;
                }

                notifier.updateAge(numValue.toInt());
              },
              decoration: InputDecoration(
                hintText: '0',
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue.shade600, width: 3),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue.shade800, width: 3),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
