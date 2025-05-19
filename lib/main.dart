import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news_app/app_provider/provider.dart';
import 'package:news_app/tabs/home_tab_aka_cat_fragments/categort_fragments.dart';
import 'package:news_app/utils/app_theme.dart';
import 'package:provider/provider.dart';

import 'tabs/news_tab/category_tab.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(ChangeNotifierProvider(create: (context) => AppProvider(),child: EasyLocalization(
      supportedLocales: [Locale('en'),Locale('ar')],
      path: 'assets/translations', // <-- change the path of the translation files
      child: MyApp()
  )));
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {


  late AppProvider provider;
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.ReadLocal();
      provider.ReadThemeMode();

    });
  }

  @override
  Widget build(BuildContext context) {
    provider= Provider.of<AppProvider>(context);
    return MaterialApp(
      darkTheme: AppTheme.darkTheme,
      theme: AppTheme.lightTheme,
      themeMode: provider.currentTheme,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: Locale(provider.CurrentLocal!),
      initialRoute: CategortFragments.routeName,
      routes: {
        CategoryTab.routeName:(context)=>CategoryTab(),
        CategortFragments.routeName:(context)=>CategortFragments()
      },
    ) ;
  }
}

