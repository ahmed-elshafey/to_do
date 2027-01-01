import 'package:flutter/material.dart';
import 'package:to_do/home/app_colors.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/providers/app_config_provider.dart';
import 'package:provider/provider.dart';
/// To show the content of the BottomSheet in language
class LanguageButtomSheet extends StatefulWidget {

  @override
  State<LanguageButtomSheet> createState() => _LanguageButtomSheetState();
}

class _LanguageButtomSheetState extends State<LanguageButtomSheet> {
  /// To access the provider outside the build
  late AppConfigProvider provider;
  @override
  Widget build(BuildContext context) {
    provider = Provider.of<AppConfigProvider>(context);
    return  Container(
      margin: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
              onTap: (){
                ///change to english
                provider.changeLanguage('en');
                /// To close the bottom sheet after the click
                Navigator.of(context).pop();
              },
              child: provider.appLanguage == 'en'?
              getSelectedItemWidget(AppLocalizations.of(context)!.english):
              getUnSelectedItemWidget(AppLocalizations.of(context)!.english)
          ),

          SizedBox(height: 15),

          InkWell(
              onTap: (){
                ///change to arabic
                provider.changeLanguage('ar');
                /// To close the bottom sheet after the click
                Navigator.of(context).pop();
              },
              child: provider.appLanguage == 'ar'?
             getSelectedItemWidget(AppLocalizations.of(context)!.arabic):
              getUnSelectedItemWidget(AppLocalizations.of(context)!.arabic)

          )
        ],
      ),
    );
  }
  //اعمل widget مسؤله عن تغير لون للغه المختاره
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
        Icon(Icons.check, size: 35,color: Theme.of(context).primaryColor)
      ],
    );
  }
  Widget getUnSelectedItemWidget(String text){
    return Text(text,
        style: Theme.of(context).textTheme.bodyMedium);
  }
}
