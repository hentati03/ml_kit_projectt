import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/theme_service.dart';
import '../services/language_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeService = Provider.of<ThemeService>(context);
    final languageService = Provider.of<LanguageService>(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.translate('settings')),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          // Appearance Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              l10n.translate('appearance'),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: SwitchListTile(
              secondary: Icon(
                themeService.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                color: themeService.isDarkMode ? Colors.amber : Colors.orange,
              ),
              title: Text(l10n.translate('dark_mode')),
              subtitle: Text(l10n.translate('dark_mode_desc')),
              value: themeService.isDarkMode,
              onChanged: (value) {
                themeService.setDarkMode(value);
              },
            ),
          ),
          const SizedBox(height: 24),
          // Language Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              l10n.translate('language'),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Column(
              children: [
                RadioListTile<String>(
                  secondary: const Text('🇬🇧', style: TextStyle(fontSize: 24)),
                  title: Text(l10n.translate('english')),
                  value: 'en',
                  groupValue: languageService.languageCode,
                  onChanged: (value) {
                    if (value != null) {
                      languageService.setLanguage(value);
                    }
                  },
                ),
                const Divider(height: 1),
                RadioListTile<String>(
                  secondary: const Text('🇫🇷', style: TextStyle(fontSize: 24)),
                  title: Text(l10n.translate('french')),
                  value: 'fr',
                  groupValue: languageService.languageCode,
                  onChanged: (value) {
                    if (value != null) {
                      languageService.setLanguage(value);
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          // App Info
          Center(
            child: Column(
              children: [
                Icon(
                  Icons.qr_code_scanner,
                  size: 48,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 8),
                Text(
                  'ScanExpress',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'v1.0.0',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
