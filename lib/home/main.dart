import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do/home/authentication/login/login_screen.dart';
import 'package:to_do/home/my_theme_data.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/providers/app_config_provider.dart';
import 'package:to_do/providers/user_provider.dart';

import 'HomeScreen.dart';
import 'authentication/register/register_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
 // await FirebaseFirestore.instance.disableNetwork();
  runApp(
      MultiProvider(providers:[
      ChangeNotifierProvider(create:(context)=>AppConfigProvider()),
        ChangeNotifierProvider(create:(context)=>UserProvider()),
      ],
          child: MyApp())

  );
}
class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      ///themes
      theme: MyThemeData.lightTheme,
      themeMode: provider.appTheme,
      ///routes
      initialRoute: LoginScreen.routeName,
      routes: {
        HomeScreen.routeName : (context) => HomeScreen(),
        RegisterScreen.routeName : (context) => RegisterScreen(),
        LoginScreen.routeName : (context) => LoginScreen(),
      },
      ///localization
      locale: Locale(provider.appLanguage),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,

    );
  }

}