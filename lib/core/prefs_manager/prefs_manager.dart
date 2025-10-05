import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../recourcese/constants.dart';

class PrefsManager{
  static late SharedPreferences prefs;
  static Future<void> init() async{
    prefs = await SharedPreferences.getInstance();
  }
  static void saveTheme(ThemeMode themeMode) async {

    String theme = themeMode == ThemeMode.light? "light" : "dark" ;
    prefs.setString(CacheConstant.themeKey, theme);
  }


  static ThemeMode? getSavedTheme(){
    String? savedTheme =  prefs.getString(CacheConstant.themeKey) ;
    if(savedTheme != null){
      if(savedTheme == "light"){
        return ThemeMode.light;
      }else{
        return ThemeMode.dark;
      }

    }
    return null;
}


static void saveLanguage(String language){
   String saveLanguage = language ;
   prefs.setString(CacheConstant.languageKey, saveLanguage);
}

static String? getSavedLanguage(){
    String? savedLanguage = prefs.getString(CacheConstant.languageKey);
    if(savedLanguage == null){
      return null;
    }
    return savedLanguage;
}
}