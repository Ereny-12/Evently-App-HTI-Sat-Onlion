import 'package:evently_app/config/theme/theme_manager.dart';
import 'package:evently_app/core/prefs_manager/prefs_manager.dart';
import 'package:evently_app/core/routes_manager.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/config_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsManager.init();

  runApp(
      ChangeNotifierProvider(
          create: (context)=> ConfigProvider(),
          child: const Evently()));
}

class Evently extends StatelessWidget {

  const Evently({super.key});


  @override
  Widget build(BuildContext context) {
    var configProvider = Provider.of<ConfigProvider>(context);
    return ScreenUtilInit(
      designSize: Size(393, 841),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context,child)=> MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateRoute: RoutesManager.getRoute,
        initialRoute: RoutesManager.mainLayout ,
        theme:ThemeManager.light ,
        darkTheme:ThemeManager.dark ,
        themeMode:configProvider.currentTheme,
        locale:Locale(configProvider.currentLang) ,
        localizationsDelegates:[
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ] ,
        supportedLocales: [
          Locale('en'), // English
          Locale('ar'), // Spanish
        ],
      ),

    );
        }
}