import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../features/cart/domain/entities/cart_item.dart';

abstract class StorageService {
  Future<void> saveCartItems(List<CartItem> items);
  Future<List<CartItem>> getCartItems();
  Future<void> clearCart();
  Future<void> saveThemeMode(String themeMode);
  Future<String?> getThemeMode();
  Future<void> saveLanguage(String languageCode);
  Future<String?> getLanguage();
}

class StorageServiceImpl implements StorageService {
  final SharedPreferences _prefs;

  StorageServiceImpl(this._prefs);

  @override
  Future<void> saveCartItems(List<CartItem> items) async {
    final List<Map<String, dynamic>> jsonList = 
        items.map((item) => item.toJson()).toList();
    await _prefs.setString(AppConstants.cartStorageKey, json.encode(jsonList));
  }

  @override
  Future<List<CartItem>> getCartItems() async {
    final String? jsonString = _prefs.getString(AppConstants.cartStorageKey);
    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }
    
    try {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((json) => CartItem.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearCart() async {
    await _prefs.remove(AppConstants.cartStorageKey);
  }

  @override
  Future<void> saveThemeMode(String themeMode) async {
    await _prefs.setString(AppConstants.themeStorageKey, themeMode);
  }

  @override
  Future<String?> getThemeMode() async {
    return _prefs.getString(AppConstants.themeStorageKey);
  }

  @override
  Future<void> saveLanguage(String languageCode) async {
    await _prefs.setString(AppConstants.languageStorageKey, languageCode);
  }

  @override
  Future<String?> getLanguage() async {
    return _prefs.getString(AppConstants.languageStorageKey);
  }
} 