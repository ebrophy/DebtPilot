import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

/// A text field that accepts monetary input and stores the value in cents.
class CurrencyInput extends StatefulWidget {
  const CurrencyInput({
    super.key,
    required this.label,
    required this.initialValueCents,
    required this.onChanged,
    this.hint,
  });

  final String label;
  final int initialValueCents;
  final ValueChanged<int> onChanged;
  final String? hint;

  @override
  State<CurrencyInput> createState() => _CurrencyInputState();
}

class _CurrencyInputState extends State<CurrencyInput> {
  late final TextEditingController _controller;
  static final _formatter = NumberFormat('#,##0.00', 'en_US');

  @override
  void initState() {
    super.initState();
    final initial = widget.initialValueCents / 100;
    _controller = TextEditingController(
      text: initial > 0 ? _formatter.format(initial) : '',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    final cleaned = value.replaceAll(RegExp(r'[^\d.]'), '');
    final parsed = double.tryParse(cleaned) ?? 0.0;
    widget.onChanged((parsed * 100).round());
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _controller,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint ?? '0.00',
        prefixText: '\$',
      ),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[\d.,]')),
      ],
      onChanged: _onChanged,
    );
  }
}
