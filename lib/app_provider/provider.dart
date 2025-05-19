import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/shared_prefs.dart';

class AppProvider extends ChangeNotifier{
  ThemeMode? currentTheme=ThemeMode.dark;
  String? currentThemeState;
  String? CurrentLocal="en";

  void changeTheme (String newTheme)
  {
    if (newTheme=="light"&&currentTheme==ThemeMode.light)
    {
      return;
    }
    else if (newTheme=="light"&&currentTheme==ThemeMode.light)
    {
      return;
    }
    else if (newTheme=="dark"&&currentTheme==ThemeMode.light)
    {
      currentTheme=ThemeMode.dark;
    }
    else if (newTheme=="light"&&currentTheme==ThemeMode.dark)
    {
      currentTheme=ThemeMode.light;
    }
    notifyListeners();
  }

  void ChangeLanguage(BuildContext context, String newlocal)
  {
    if(CurrentLocal==newlocal)
    {
      return;
    }
    CurrentLocal=newlocal;
    context.setLocale(Locale(newlocal));
    notifyListeners();
  }

  void ReadLocal() async
  {
    SharedPreferences share= await SharedPreferences.getInstance();
    CurrentLocal = share.getString(sharedPrefs.LocalePref)??"en";
    notifyListeners();
  }

  void WriteLocal(String newlocal)async
  {
    SharedPreferences share= await SharedPreferences.getInstance();
    await share.setString(sharedPrefs.LocalePref, newlocal);
  }

  void ReadThemeMode()async
  {
    SharedPreferences share= await SharedPreferences.getInstance();
    currentThemeState=share.getString(sharedPrefs.ThemePref)??"dark";
    currentThemeState=="dark"?currentTheme=ThemeMode.dark:currentTheme=ThemeMode.light;
    notifyListeners();
  }

  void WriteThemeMode(String newTheme)async
  {
    SharedPreferences share= await SharedPreferences.getInstance();
    await share.setString(sharedPrefs.ThemePref, newTheme);
  }
}