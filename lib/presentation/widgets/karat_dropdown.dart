import 'package:flutter/material.dart';
import 'package:gold_price_calculator/core/localization/l10n/app_localizations.dart';

class KaratDropdown extends StatelessWidget {
  final int value;
  final ValueChanged<int?> onChanged;

  const KaratDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return DropdownButtonFormField<int>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: l10n.karatLabel,
        border: const OutlineInputBorder(),
      ),
      items: const [
        DropdownMenuItem(value: 24, child: Text('24K')),
        DropdownMenuItem(value: 22, child: Text('22K')),
        DropdownMenuItem(value: 18, child: Text('18K')),
      ],
      onChanged: onChanged,
    );
  }
}
