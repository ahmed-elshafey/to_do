import 'package:flutter/material.dart';
import 'package:to_do/home/app_colors.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/providers/app_config_provider.dart';
import 'package:provider/provider.dart';

/// To show the content of the BottomSheet in theme
class ThemeButtomSheet extends StatefulWidget {
  const ThemeButtomSheet({super.key});

  @override
  State<ThemeButtomSheet> createState() => _ThemeButtomSheetState();
}

class _ThemeButtomSheetState extends State<ThemeButtomSheet> {
  /// To access the provider outside the build
  late AppConfigProvider provider;
  @override
  Widget build(BuildContext context) {
    provider = Provider.of<AppConfigProvider>(context);
    return Container(
      margin: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
              onTap: (){
                ///change to dark
                provider.changeTheme(ThemeMode.dark);
                /// To close the bottom sheet after the click
                Navigator.of(context).pop();

              },
              ///dark
              child: provider.isDarkMode()?
              getSelectedItemWidget(AppLocalizations.of(context)!.dark):
              getUnSelectedItemWidget(AppLocalizations.of(context)!.dark)
          ),

          SizedBox(height: 15),

          InkWell(
              onTap: (){
                ///change to light
                provider.changeTheme(ThemeMode.light);
                /// To close the bottom sheet after the click
                Navigator.of(context).pop();
              },
              child: provider.appTheme == ThemeMode.light?
              getSelectedItemWidget(AppLocalizations.of(context)!.light):
              getUnSelectedItemWidget(AppLocalizations.of(context)!.light)

          )
        ],
      ),
    );
  }

  Widget getSelectedItemWidget(String text){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: provider.isDarkMode()?
                AppColors.blackDarkColor : ///change color
                Theme.of(context).primaryColor)
        ),
        Icon(Icons.check, size: 35,color: provider.isDarkMode()?
        AppColors.blackDarkColor : ///change color
        Theme.of(context).primaryColor)
      ],
    );
  }
  Widget getUnSelectedItemWidget(String text){
    return Text(text,
        style: Theme.of(context).textTheme.bodyMedium);
  }
}

