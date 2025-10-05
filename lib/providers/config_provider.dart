import 'package:evently_app/core/prefs_manager/prefs_manager.dart';
import 'package:flutter/material.dart';

class ConfigProvider extends ChangeNotifier{
  ThemeMode currentTheme =  PrefsManager.getSavedTheme() ?? ThemeMode.light;
  String currentLang = PrefsManager.getSavedLanguage() ?? "en";

  void changeAppTheme (newTheme){
    if(currentTheme == newTheme) return;
    currentTheme = newTheme;
    PrefsManager.saveTheme(currentTheme);
    notifyListeners();
  }


  bool get isDarkEnabled => currentTheme == ThemeMode.dark;

  void changAppLang (String newLang){
    if(currentLang == newLang) return;
    currentLang = newLang;
    PrefsManager.saveLanguage(currentLang);
    notifyListeners();
  }


  bool get isEnglishEnabled => currentLang == "en";
}