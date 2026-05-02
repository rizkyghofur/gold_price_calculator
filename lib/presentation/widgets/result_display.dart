import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/localization/l10n/app_localizations.dart';
import '../../core/utils/currency_formatter.dart';

class ResultDisplay extends StatelessWidget {
  final double pricePerGram;
  final double totalPrice;
  final DateTime lastUpdate;

  const ResultDisplay({
    super.key,
    required this.pricePerGram,
    required this.totalPrice,
    required this.lastUpdate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    // Properly localized date format
    final formattedDate = DateFormat.yMMMMd(locale).add_jm().format(lastUpdate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.calculationResult,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        _buildInfoRow(
          context,
          l10n.pricePerGram24K,
          CurrencyFormatter.toIDR(pricePerGram),
        ),
        _buildInfoRow(
          context,
          l10n.pricePerGram22K,
          CurrencyFormatter.toIDR(pricePerGram * (22 / 24)),
        ),
        _buildInfoRow(
          context,
          l10n.pricePerGram18K,
          CurrencyFormatter.toIDR(pricePerGram * (18 / 24)),
        ),
        _buildInfoRow(
          context,
          l10n.totalEstimation,
          CurrencyFormatter.toIDR(totalPrice),
          isTotal: true,
        ),
        const SizedBox(height: 16),
        Text(
          l10n.lastUpdate(formattedDate),
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value, {
    bool isTotal = false,
  }) {
    final textStyle = isTotal
        ? const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
        : const TextStyle(fontSize: 14, color: Colors.grey);
    final valueStyle = isTotal
        ? const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.amber,
          )
        : const TextStyle(fontSize: 16, fontWeight: FontWeight.w600);

    return LayoutBuilder(
      builder: (context, constraints) {
        // Simple heuristic to decide between Row and Column
        final isVeryLong = (label.length + value.length) > 35;

        Widget content = isVeryLong
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(label, style: textStyle),
                  const SizedBox(height: 4),
                  Text(value, style: valueStyle, textAlign: TextAlign.end),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text(label, style: textStyle)),
                  const SizedBox(width: 8),
                  Text(value, style: valueStyle),
                ],
              );

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: isTotal
              ? Container(
                  padding: const EdgeInsets.all(16),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.amber.withAlpha(25),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.amber.withAlpha(76)),
                  ),
                  child: content,
                )
              : content,
        );
      },
    );
  }
}
