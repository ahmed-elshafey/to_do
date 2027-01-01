import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do/home/app_colors.dart';
import 'package:to_do/home/authentication/login/login_screen.dart';
import 'package:to_do/home/settings/settings_tab.dart';
import 'package:to_do/home/task_list/add_task_bottom_sheet.dart';
import 'package:to_do/home/task_list/task_list.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/providers/app_config_provider.dart';

import '../providers/user_provider.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName= 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);
    return Scaffold(
      appBar: AppBar(
        // toolbarHeight: MediaQuery.of(context).size.height*0.2,
        title: Text(
          selectedIndex == 0 ?'${AppLocalizations.of(context)!.app_title} {${userProvider.currentUser!.name!}}':
          AppLocalizations.of(context)!.settings,
        style: Theme.of(context).textTheme.titleLarge,),
        actions: [
          IconButton(onPressed: (){
            ///to handle the UI of apearnce of user task without other users tasks
            provider.tasksList = [];
            userProvider.currentUser = null;
            Navigator.of(context).pushReplacementNamed(LoginScreen.routeName);
          }, icon: Icon(Icons.logout))
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        /// To create the notch in the BottomNavigationBar
        shape: CircularNotchedRectangle(),
        notchMargin: 8,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15)
          ),
          child: BottomNavigationBar(
            /// For the over float problem
              type: BottomNavigationBarType.fixed,
              iconSize: 22,


            currentIndex: selectedIndex,
              onTap: (index){
                selectedIndex = index;
                setState(() {

                });
              },
              items: [
                BottomNavigationBarItem(
                    icon: Icon(Icons.list),
                    label: AppLocalizations.of(context)!.task_list,
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.settings),
                  label: AppLocalizations.of(context)!.settings,
                )
              ]),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          addTaskBottomSheet();
        },
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: Column(
        children: [
          Container(
            color: AppColors.primaryLightColor,
            width: double.infinity,
            height: MediaQuery.of(context).size.height*0.1,

          ),
          Expanded(
            /// Used for Navigation
              child: selectedIndex == 0 ? TaskListTab() : SettingsTap(),
          )
        ],
      ),

    );
  }

  void addTaskBottomSheet() {
    showModalBottomSheet(context: context,
        builder: (context) => AddTaskBottomSheet()
    );
  }

}