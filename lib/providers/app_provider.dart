import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/app_database.dart';
import '../models/prophet_dua.dart';
import '../services/notification_service.dart';

class AppProvider extends ChangeNotifier {
  List<ProphetDua> _duas = [];
  Set<String> _favoriteIds = {};
  bool _notificationsEnabled = false;
  double _fontSize = 20.0;
  String _searchQuery = '';

  List<ProphetDua> get duas => _duas;
  bool get notificationsEnabled => _notificationsEnabled;
  double get fontSize => _fontSize;
  String get searchQuery => _searchQuery;

  AppProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    _favoriteIds = (prefs.getStringList('favorite_ids') ?? []).toSet();
    _notificationsEnabled = prefs.getBool('notifications_enabled') ?? false;
    _fontSize = prefs.getDouble('font_size') ?? 20.0;

    _duas = AppDatabase.allDuas.map((dua) {
      dua.isFavorite = _favoriteIds.contains(dua.id);
      return dua;
    }).toList();

    notifyListeners();
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorite_ids', _favoriteIds.toList());
  }

  void toggleFavorite(String duaId) {
    final index = _duas.indexWhere((d) => d.id == duaId);
    if (index != -1) {
      _duas[index].isFavorite = !_duas[index].isFavorite;
      if (_duas[index].isFavorite) {
        _favoriteIds.add(duaId);
      } else {
        _favoriteIds.remove(duaId);
      }
      _saveFavorites();
      notifyListeners();
    }
  }

  List<ProphetDua> get favoriteDuas {
    return _duas.where((d) => d.isFavorite).toList();
  }

  List<ProphetDua> getDuasForProphet(String prophetId) {
    return _duas.where((d) => d.prophetId == prophetId).toList();
  }

  ProphetDua get randomDua {
    if (_duas.isEmpty) return AppDatabase.allDuas.first;
    final random = Random();
    return _duas[random.nextInt(_duas.length)];
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<ProphetDua> searchDuas() {
    if (_searchQuery.trim().isEmpty) return [];
    final q = _searchQuery.trim().toLowerCase();
    return _duas.where((d) {
      return d.title.toLowerCase().contains(q) ||
          d.text.toLowerCase().contains(q) ||
          d.prophetName.toLowerCase().contains(q) ||
          d.source.toLowerCase().contains(q) ||
          d.explanation.toLowerCase().contains(q);
    }).toList();
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    _notificationsEnabled = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications_enabled', enabled);
    await NotificationService().scheduleDailyNotification(enabled);
    notifyListeners();
  }

  Future<void> setFontSize(double size) async {
    _fontSize = size;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('font_size', size);
    notifyListeners();
  }
}
