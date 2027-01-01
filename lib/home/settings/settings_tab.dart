import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do/home/settings/theme_buttom_sheet.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_config_provider.dart';
import '../app_colors.dart';
import 'language_buttom_sheet.dart';

class SettingsTap extends StatefulWidget {

  @override
  State<SettingsTap> createState() => _SettingsTapState();
}

class _SettingsTapState extends State<SettingsTap> {
  /// To show the content of the BottomSheet in theme
  late AppConfigProvider provider;
  @override
  Widget build(BuildContext context) {
    provider = Provider.of<AppConfigProvider>(context);
    return Container(
      margin: EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(AppLocalizations.of(context)!.language,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 15),
          InkWell(
            onTap: (){
              showLanguageButtomSheet();
            },
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                  color: AppColors.primaryLightColor,
                  borderRadius: BorderRadius.circular(15)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(provider.appLanguage=="en"?
                  AppLocalizations.of(context)!.english:
                  AppLocalizations.of(context)!.arabic,
                    style: Theme.of(context).textTheme.bodySmall,),
                  Icon(Icons.arrow_drop_down, size: 35,)
                ],
              ),
            ),
          ),

          SizedBox(height: 15),

          // Text(AppLocalizations.of(context)!.theme,
          //   style: Theme.of(context).textTheme.bodyMedium,
          // ),
          // SizedBox(height: 15),
          // InkWell(
          //   onTap: (){
          //     showThemeButtomSheet();
          //   },
          //   child: Container(
          //     padding: EdgeInsets.all(15),
          //     decoration: BoxDecoration(
          //         color: AppColors.primaryLightColor,
          //         borderRadius: BorderRadius.circular(15)
          //     ),
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //       children: [
          //         Text(
          //           provider.isDarkMode()?
          //           AppLocalizations.of(context)!.dark
          //               :
          //           AppLocalizations.of(context)!.light,
          //           style: Theme.of(context).textTheme.bodySmall,),
          //         Icon(Icons.arrow_drop_down, size: 35,)
          //       ],
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
  /// To show the content of the BottomSheet in language
  void showLanguageButtomSheet(){

    showModalBottomSheet(
        backgroundColor: provider.isDarkMode()?
        Theme.of(context).primaryColor
            :
        AppColors.backgroundDarkColor,
        context: context,
        builder: (context) => LanguageButtomSheet());

  }
  /// To show the content of the BottomSheet in theme
  void showThemeButtomSheet() {
    showModalBottomSheet(
        backgroundColor: provider.isDarkMode()?
        Theme.of(context).primaryColor
            :
        AppColors.whiteColor,
        context: context,
        builder: (context) => ThemeButtomSheet());
  }
}

