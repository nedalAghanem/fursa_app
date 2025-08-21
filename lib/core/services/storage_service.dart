// lib/core/services/storage_service.dart
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  // Keys for storage
  static const String _languageKey = 'app_language';
  static const String _themeKey = 'app_theme';
  static const String _notificationKey = 'notifications_enabled';
  static const String _jobPreferenceCountryKey = 'job_preference_country';
  static const String _favoriteJobsKey = 'favorite_jobs';
  static const String _recentSearchesKey = 'recent_searches';

  // Language preferences
  Future<void> setLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, languageCode);
  }

  Future<String> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_languageKey) ?? 'en'; // Default to English
  }

  // Theme preferences
  Future<void> setTheme(String theme) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, theme);
  }

  Future<String> getTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_themeKey) ?? 'light';
  }

  // Notification preferences
  Future<void> setNotificationsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notificationKey, enabled);
  }

  Future<bool> areNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_notificationKey) ?? true; // Default to enabled
  }

  // Job preference country
  Future<void> setJobPreferenceCountry(String country) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_jobPreferenceCountryKey, country);
  }

  Future<String?> getJobPreferenceCountry() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_jobPreferenceCountryKey);
  }

  // Favorite jobs (for offline access)
  Future<void> saveFavoriteJobs(List<Map<String, dynamic>> jobs) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(jobs);
    await prefs.setString(_favoriteJobsKey, jsonString);
  }

  Future<List<Map<String, dynamic>>> getFavoriteJobs() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_favoriteJobsKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.cast<Map<String, dynamic>>();
    }
    return [];
  }

  // Recent searches
  Future<void> addRecentSearch(String searchTerm) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> recentSearches = await getRecentSearches();

    // Remove if already exists
    recentSearches.remove(searchTerm);

    // Add to beginning
    recentSearches.insert(0, searchTerm);

    // Keep only last 10 searches
    if (recentSearches.length > 10) {
      recentSearches = recentSearches.sublist(0, 10);
    }

    await prefs.setStringList(_recentSearchesKey, recentSearches);
  }

  Future<List<String>> getRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_recentSearchesKey) ?? [];
  }

  Future<void> clearRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_recentSearchesKey);
  }

  // Generic methods
  Future<void> setString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  Future<void> setBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  Future<bool?> getBool(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key);
  }

  Future<void> setInt(String key, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(key, value);
  }

  Future<int?> getInt(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(key);
  }

  Future<void> remove(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}