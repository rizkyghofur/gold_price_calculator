import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/gold_provider.dart';
import '../../providers/settings_provider.dart';
import '../widgets/karat_dropdown.dart';
import '../widgets/weight_input_field.dart';
import '../widgets/result_display.dart';
import '../../core/localization/l10n/app_localizations.dart';

class GoldPricePage extends StatefulWidget {
  const GoldPricePage({super.key});

  @override
  State<GoldPricePage> createState() => _GoldPricePageState();
}

class _GoldPricePageState extends State<GoldPricePage> {
  final _formKey = GlobalKey<FormState>();
  final _weightController = TextEditingController();

  @override
  void dispose() {
    _weightController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      context.read<GoldProvider>().fetchGoldPrice();
    });
  }

  void _showLanguageDialog(BuildContext context) {
    final settings = context.read<SettingsProvider>();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          AppLocalizations.of(context)!.selectLanguage,
        ), // Reusing refresh or adding new key?
        // Actually I should add a specific key for "Select Language"
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Text('🇮🇩', style: TextStyle(fontSize: 24)),
              title: const Text('Bahasa Indonesia'),
              trailing: settings.locale.languageCode == 'id'
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                settings.setLocale(const Locale('id'));
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Text('🇺🇸', style: TextStyle(fontSize: 24)),
              title: const Text('English'),
              trailing: settings.locale.languageCode == 'en'
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                settings.setLocale(const Locale('en'));
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsProvider>();
    final platformBrightness = MediaQuery.platformBrightnessOf(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(
              (settings.themeMode == ThemeMode.dark ||
                      (settings.themeMode == ThemeMode.system &&
                          platformBrightness == Brightness.dark))
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () => settings.toggleTheme(platformBrightness),
          ),
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () => _showLanguageDialog(context),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              _weightController.clear();
              context.read<GoldProvider>().fetchGoldPrice();
            },
          ),
        ],
      ),
      body: Consumer<GoldProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('${l10n.retry}: ${provider.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.fetchGoldPrice(),
                    child: Text(l10n.retry),
                  ),
                ],
              ),
            );
          }

          if (provider.goldPrice == null) {
            return Center(child: Text(l10n.noData));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          KaratDropdown(
                            value: provider.selectedKarat,
                            onChanged: (value) {
                              if (value != null) {
                                provider.updateKarat(value);
                              }
                            },
                          ),
                          const SizedBox(height: 16),
                          WeightInputField(
                            controller: _weightController,
                            onChanged: (value) {
                              final weight = double.tryParse(value) ?? 0.0;
                              provider.updateWeight(weight);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ResultDisplay(
                    pricePerGram: provider.goldPrice!.basePrice,
                    totalPrice: provider.totalPrice,
                    lastUpdate: provider.goldPrice!.timestamp,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
