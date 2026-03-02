import 'package:flutter/material.dart';

class LabeledCheckbox extends StatelessWidget {
  const LabeledCheckbox({
    required this.label,
    required this.padding,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final EdgeInsets padding;
  final bool value;
  final Function onChanged;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: Text(
        label,
        style: TextStyle(fontSize: 17),
      ),
      activeColor: Colors.amber,
      value: value,
      onChanged: (bool? newValue) {
        onChanged(newValue);
      },
    );
  }
}
