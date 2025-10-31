import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/settings_viewmodel.dart';
import '../../models/currency_model.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: Consumer<SettingsViewModel>(
        builder: (context, settingsViewModel, child) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Currency Selection Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.attach_money,
                            color: Theme.of(context).primaryColor,
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Currency',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Select your preferred currency',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Currency Options
                      ...Currency.values.map((currency) {
                        final isSelected =
                            settingsViewModel.selectedCurrency == currency;
                        return RadioListTile<Currency>(
                          title: Text(currency.displayName),
                          subtitle: Text(
                            'Symbol: ${currency.symbol}',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                          value: currency,
                          groupValue: settingsViewModel.selectedCurrency,
                          onChanged: (value) {
                            if (value != null) {
                              settingsViewModel.setCurrency(value);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Currency changed to ${value.displayName}',
                                  ),
                                  backgroundColor: Colors.green,
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            }
                          },
                          activeColor: Theme.of(context).primaryColor,
                          selected: isSelected,
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
