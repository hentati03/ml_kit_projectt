import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageService extends ChangeNotifier {
  static const String _languageKey = 'languageCode';
  Locale _locale = const Locale('en');

  Locale get locale => _locale;
  String get languageCode => _locale.languageCode;

  LanguageService() {
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_languageKey) ?? 'en';
    _locale = Locale(languageCode);
    notifyListeners();
  }

  Future<void> setLanguage(String languageCode) async {
    _locale = Locale(languageCode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, languageCode);
    notifyListeners();
  }

  Future<void> toggleLanguage() async {
    final newCode = _locale.languageCode == 'en' ? 'fr' : 'en';
    await setLanguage(newCode);
  }
}

// App Translations
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // General
      'app_title': 'ScanExpress',
      'cancel': 'Cancel',
      'close': 'Close',
      'copy': 'Copy',
      'delete': 'Delete',
      'error': 'Error',
      'success': 'Success',
      'settings': 'Settings',
      
      // Home Screen
      'welcome_back': 'Welcome back!',
      'choose_service': 'Choose a Service',
      'text_recognition': 'Text Recognition',
      'text_from_images': 'Extract text from images',
      'barcode_scanner': 'Barcode Scanner',
      'scan_qr_barcodes': 'Scan QR & barcodes',
      'about_app': 'About this App',
      'built_with': 'Built with Flutter & Firebase ML Kit',
      
      // Auth
      'sign_out': 'Sign Out',
      'sign_out_confirm': 'Are you sure you want to sign out?',
      'signed_out_success': 'Signed out successfully',
      'error_signing_out': 'Error signing out',
      
      // History
      'history': 'History',
      'no_history': 'No scan history yet',
      'start_scanning': 'Start scanning to see your results here',
      'delete_item': 'Delete Item',
      'delete_confirm': 'Are you sure you want to delete this item?',
      'item_deleted': 'Item deleted',
      
      // Scanner
      'select_image': 'Select Image',
      'camera': 'Camera',
      'gallery': 'Gallery',
      'process_image': 'Process Image',
      'processing': 'Processing...',
      'no_text_found': 'No text found in image',
      'no_barcode_found': 'No barcode found in image',
      'text_saved': 'Text saved to history',
      'barcode_saved': 'barcode(s) saved to history',
      'copied_clipboard': 'Copied to clipboard',
      'failed_pick_image': 'Failed to pick image',
      'failed_process': 'Failed to process image',
      
      // Settings
      'appearance': 'Appearance',
      'dark_mode': 'Dark Mode',
      'dark_mode_desc': 'Switch between light and dark theme',
      'language': 'Language',
      'language_desc': 'Choose your preferred language',
      'english': 'English',
      'french': 'French',
      
      // About
      'about_title': 'About ScanExpress',
      'about_content': 'This application demonstrates the power of Firebase ML Kit by providing text recognition and barcode scanning capabilities.\n\nFeatures:\n• Text Recognition (OCR)\n• Barcode & QR Code Scanner\n• History tracking\n• User authentication\n\nBuilt with Flutter & Firebase.',
    },
    'fr': {
      // General
      'app_title': 'ScanExpress',
      'cancel': 'Annuler',
      'close': 'Fermer',
      'copy': 'Copier',
      'delete': 'Supprimer',
      'error': 'Erreur',
      'success': 'Succès',
      'settings': 'Paramètres',
      
      // Home Screen
      'welcome_back': 'Bon retour !',
      'choose_service': 'Choisir un Service',
      'text_recognition': 'Reconnaissance de Texte',
      'text_from_images': 'Extraire le texte des images',
      'barcode_scanner': 'Scanner de Code-barres',
      'scan_qr_barcodes': 'Scanner QR & codes-barres',
      'about_app': 'À propos de l\'application',
      'built_with': 'Créé avec Flutter & Firebase ML Kit',
      
      // Auth
      'sign_out': 'Déconnexion',
      'sign_out_confirm': 'Êtes-vous sûr de vouloir vous déconnecter ?',
      'signed_out_success': 'Déconnexion réussie',
      'error_signing_out': 'Erreur lors de la déconnexion',
      
      // History
      'history': 'Historique',
      'no_history': 'Pas encore d\'historique',
      'start_scanning': 'Commencez à scanner pour voir vos résultats ici',
      'delete_item': 'Supprimer l\'élément',
      'delete_confirm': 'Êtes-vous sûr de vouloir supprimer cet élément ?',
      'item_deleted': 'Élément supprimé',
      
      // Scanner
      'select_image': 'Sélectionner une Image',
      'camera': 'Caméra',
      'gallery': 'Galerie',
      'process_image': 'Traiter l\'Image',
      'processing': 'Traitement...',
      'no_text_found': 'Aucun texte trouvé dans l\'image',
      'no_barcode_found': 'Aucun code-barres trouvé dans l\'image',
      'text_saved': 'Texte enregistré dans l\'historique',
      'barcode_saved': 'code-barres enregistré(s) dans l\'historique',
      'copied_clipboard': 'Copié dans le presse-papiers',
      'failed_pick_image': 'Échec de la sélection d\'image',
      'failed_process': 'Échec du traitement de l\'image',
      
      // Settings
      'appearance': 'Apparence',
      'dark_mode': 'Mode Sombre',
      'dark_mode_desc': 'Basculer entre le thème clair et sombre',
      'language': 'Langue',
      'language_desc': 'Choisissez votre langue préférée',
      'english': 'Anglais',
      'french': 'Français',
      
      // About
      'about_title': 'À propos de ScanExpress',
      'about_content': 'Cette application démontre la puissance de Firebase ML Kit en offrant des fonctionnalités de reconnaissance de texte et de scan de codes-barres.\n\nFonctionnalités :\n• Reconnaissance de texte (OCR)\n• Scanner de codes-barres & QR\n• Suivi de l\'historique\n• Authentification utilisateur\n\nCréé avec Flutter & Firebase.',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? 
           _localizedValues['en']?[key] ?? 
           key;
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'fr'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
