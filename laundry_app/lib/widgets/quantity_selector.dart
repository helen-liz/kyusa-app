import 'package:flutter/material.dart';

class QuantitySelector extends StatelessWidget {
  final int value;
  final Function(int) onChanged;

  const QuantitySelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _btn("-", () => onChanged(value > 1 ? value - 1 : 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(value.toString()),
        ),
        _btn("+", () => onChanged(value + 1)),
      ],
    );
  }

  Widget _btn(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(text),
      ),
    );
  }
}