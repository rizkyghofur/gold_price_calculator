import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/localization/l10n/app_localizations.dart';

class WeightInputField extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final TextEditingController? controller;

  const WeightInputField({super.key, required this.onChanged, this.controller});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: l10n.weightLabel,
        border: const OutlineInputBorder(),
        hintText: l10n.weightHint,
      ),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
        TextInputFormatter.withFunction((oldValue, newValue) {
          final text = newValue.text;
          if (text.isEmpty) return newValue;
          final parts = text.split('.');
          if (parts.length > 2) return oldValue;
          if (parts.length == 2 && parts[1].length > 4) return oldValue;
          return newValue;
        }),
      ],
      onChanged: onChanged,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return l10n.weightEmptyError;
        }
        final weight = double.tryParse(value);
        if (weight == null || weight < 0) {
          return l10n.weightInvalidError;
        }
        return null;
      },
    );
  }
}
