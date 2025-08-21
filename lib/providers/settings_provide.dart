// lib/providers/settings_provider.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../core/services/api_service.dart';
import '../core/services/storage_service.dart';
import '../models/faq_model.dart';

class SettingsProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  // App settings
  Locale _locale = const Locale('ar'); // Default to Arabic
  bool _notificationsEnabled = true;
  bool _jobAlertsEnabled = true;
  int? _preferredCountryId;

  // Data
  List<FAQ> _faqs = [];
  String _privacyPolicy = '';
  String _termsAndConditions = '';

  // Loading states
  bool _isLoading = false;
  bool _isFaqsLoading = false;
  bool _isPolicyLoading = false;

  // Error handling
  String? _error;

  // Getters
  Locale get locale => _locale;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get jobAlertsEnabled => _jobAlertsEnabled;
  int? get preferredCountryId => _preferredCountryId;
  List<FAQ> get faqs => _faqs;
  String get privacyPolicy => _privacyPolicy;
  String get termsAndConditions => _termsAndConditions;
  bool get isLoading => _isLoading;
  bool get isFaqsLoading => _isFaqsLoading;
  bool get isPolicyLoading => _isPolicyLoading;
  String? get error => _error;
  bool get isArabic => _locale.languageCode == 'ar';

  // Initialize settings from storage
  Future<void> initializeSettings() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Load saved settings
      final savedLocale = await _storageService.getLanguage();
      if (savedLocale != null) {
        _locale = Locale(savedLocale);
      }

      _notificationsEnabled = await _storageService.getNotificationSettings() ?? true;
      _jobAlertsEnabled = await _storageService.getJobAlertSettings() ?? true;
      _preferredCountryId = await _storageService.getPreferredCountry();

    } catch (e) {
      _error = 'Failed to load settings';
      debugPrint('Settings initialization error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Change language
  Future<void> changeLanguage(String languageCode) async {
    try {
      _locale = Locale(languageCode);
      await _storageService.saveLanguage(languageCode);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to change language';
      notifyListeners();
      debugPrint('Change language error: $e');
    }
  }

  // Toggle notifications
  Future<void> toggleNotifications(bool enabled) async {
    try {
      _notificationsEnabled = enabled;
      await _storageService.saveNotificationSettings(enabled);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update notification settings';
      notifyListeners();
      debugPrint('Toggle notifications error: $e');
    }
  }

  // Toggle job alerts
  Future<void> toggleJobAlerts(bool enabled) async {
    try {
      _jobAlertsEnabled = enabled;
      await _storageService.saveJobAlertSettings(enabled);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update job alert settings';
      notifyListeners();
      debugPrint('Toggle job alerts error: $e');
    }
  }

  // Set preferred country
  Future<void> setPreferredCountry(int countryId) async {
    try {
      _preferredCountryId = countryId;
      await _storageService.savePreferredCountry(countryId);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update preferred country';
      notifyListeners();
      debugPrint('Set preferred country error: $e');
    }
  }

  // Fetch FAQs
  Future<void> fetchFAQs() async {
    _isFaqsLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getFAQs();

      if (response['success'] == true) {
        final List<dynamic> faqsData = response['data'] ?? [];
        _faqs = faqsData.map((json) => FAQ.fromJson(json)).toList();
      } else {
        _error = response['message'] ?? 'Failed to fetch FAQs';
      }
    } catch (e) {
      _error = 'Network error. Please check your connection.';
      debugPrint('Fetch FAQs error: $e');
    } finally {
      _isFaqsLoading = false;
      notifyListeners();
    }
  }

  // Fetch privacy policy and terms
  Future<void> fetchPolicies() async {
    _isPolicyLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getPolicies();

      if (response['success'] == true) {
        final policies = response['data'];
        _privacyPolicy = policies['privacy_policy'] ?? '';
        _termsAndConditions = policies['terms_and_conditions'] ?? '';
      } else {
        _error = response['message'] ?? 'Failed to fetch policies';
      }
    } catch (e) {
      _error = 'Network error. Please check your connection.';
      debugPrint('Fetch policies error: $e');
    } finally {
      _isPolicyLoading = false;
      notifyListeners();
    }
  }

  // Send help and feedback
  Future<bool> sendHelpFeedback({
    required String name,
    required String email,
    required String subject,
    required String message,
    List<String>? attachments,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.sendHelpFeedback(
        name: name,
        email: email,
        subject: subject,
        message: message,
        attachments: attachments,
      );

      if (response['success'] == true) {
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = response['message'] ?? 'Failed to send feedback';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = 'Network error. Please check your connection.';
      _isLoading = false;
      notifyListeners();
      debugPrint('Send help feedback error: $e');
      return false;
    }
  }

  // Get localized text direction
  TextDirection get textDirection => _locale.languageCode == 'ar'
      ? TextDirection.rtl
      : TextDirection.ltr;

  // Get app theme based on locale
  ThemeData getTheme() {
    return ThemeData(
      primarySwatch: Colors.teal,
      primaryColor: const Color(0xFF4DB6AC),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      fontFamily: _locale.languageCode == 'ar' ? 'Cairo' : 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF4DB6AC),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4DB6AC),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF4DB6AC)),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarTheme(
        backgroundColor: Color(0xFF4DB6AC),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Reset all settings to default
  Future<void> resetSettings() async {
    try {
      _locale = const Locale('ar');
      _notificationsEnabled = true;
      _jobAlertsEnabled = true;
      _preferredCountryId = null;

      await _storageService.clearSettings();
      notifyListeners();
    } catch (e) {
      _error = 'Failed to reset settings';
      notifyListeners();
      debugPrint('Reset settings error: $e');
    }
  }

  // Export user data (GDPR compliance)
  Future<Map<String, dynamic>?> exportUserData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.exportUserData();

      if (response['success'] == true) {
        _isLoading = false;
        notifyListeners();
        return response['data'];
      } else {
        _error = response['message'] ?? 'Failed to export user data';
        _isLoading = false;
        notifyListeners();
        return null;
      }
    } catch (e) {
      _error = 'Network error. Please check your connection.';
      _isLoading = false;
      notifyListeners();
      debugPrint('Export user data error: $e');
      return null;
    }
  }

  // Delete user account
  Future<bool> deleteAccount() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.deleteAccount();

      if (response['success'] == true) {
        // Clear all local data
        await _storageService.clearAll();

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = response['message'] ?? 'Failed to delete account';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = '
