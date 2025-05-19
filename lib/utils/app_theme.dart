import 'package:flutter/material.dart';
import 'package:news_app/utils/app_styles.dart';

class AppTheme{

  static ThemeData lightTheme = ThemeData(
    primaryColor: Colors.white,
      secondaryHeaderColor: Colors.black87,
      iconTheme: IconThemeData(color: Colors.black),
    appBarTheme: AppBarTheme(iconTheme: IconThemeData(color: Colors.black)),
    textTheme: TextTheme(
      headlineSmall: AppStyles.bold12black,
      headlineMedium: AppStyles.bold16black,
      headlineLarge: AppStyles.bold22black,
      labelLarge: AppStyles.bold22white
    )
  );


  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: Colors.black54,
    primaryColor: Colors.black,
      appBarTheme: AppBarTheme(iconTheme: IconThemeData(color: Colors.black)),
      iconTheme: IconThemeData(color: Colors.white),
      secondaryHeaderColor: Colors.white,
      textTheme: TextTheme(
          headlineSmall: AppStyles.bold12white,
          headlineMedium: AppStyles.bold16white,
          headlineLarge: AppStyles.bold22white,
          labelLarge: AppStyles.bold22black
      )
  );

}