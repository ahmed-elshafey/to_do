import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do/firebase_utils.dart';
import 'package:to_do/home/app_colors.dart';
import 'package:to_do/providers/user_provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_config_provider.dart';
import '../model/task.dart';

class AddTaskBottomSheet extends StatefulWidget {

  @override
  State<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends State<AddTaskBottomSheet> {
  var selectedDate = DateTime.now();
  var formKey = GlobalKey<FormState>();
  String title = '' ;
  String description = '' ;
  late AppConfigProvider provider;
  @override
  Widget build(BuildContext context) {
    provider = Provider.of<AppConfigProvider>(context);
    return Container(
      margin: EdgeInsets.all(12),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Text(AppLocalizations.of(context)!.add_new_task,
            style: Theme.of(context).textTheme.titleMedium,
            ),
            ///add
            Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: TextFormField(
                        onChanged: (text){
                          title = text;
                        },
                        validator: (text){
                          if(text == null || text.isEmpty){
                            return AppLocalizations.of(context)!.please_enter_task_title;
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                            hintText: AppLocalizations.of(context)!.enter_task_title
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: TextFormField(
                        onChanged: (text){
                          description = text;
                        },
                        /// to make sure the user enter data
                        validator: (text){
                          if(text == null || text.isEmpty){
                            return AppLocalizations.of(context)!.please_enter_task_description;
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                            hintText: AppLocalizations.of(context)!.enter_task_description
                        ),
                        maxLines: 4,
                      ),
                    ),
        
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: Text(AppLocalizations.of(context)!.select_date,
                        style: Theme.of(context).textTheme.titleSmall,
                        textAlign: TextAlign.start,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: TextButton(
                        onPressed: (){
                          showCalender();
                        },
                        child: Text('${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: (){
                        addTask();
                      },
                      child: Text(AppLocalizations.of(context)!.add,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryLightColor,
                      )
                    )
                  ],
                ))
          ],
        ),
      ),
    );
  }
  void showCalender() async{
    var choosenDate = await showDatePicker(context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days:365)),
    );
    selectedDate = choosenDate ?? selectedDate;
    setState(() {

    });
  }
  void addTask() {
    if(formKey.currentState?.validate() == true){
      /// add task
      /// step 1 create object from type task
      Task task = Task(title: title, description: description, dateTime: selectedDate, isDone: false);
      /// step 2 add task to firebase
      /// use time out due to future function
      var userProvider = Provider.of<UserProvider>(context,listen: false);
      FirebaseUtils.addTaskToFireStore(task,
          userProvider.currentUser!.id!).then((value){
        print(AppLocalizations.of(context)!.task_added_successfully);
        provider.getAllTasksFromFireStore(userProvider.currentUser!.id!);
        Navigator.pop(context);
      }).timeout(
        Duration(seconds: 1), onTimeout: (){
          print(AppLocalizations.of(context)!.task_added_successfully);
          provider.getAllTasksFromFireStore(userProvider.currentUser!.id!);
          Navigator.pop(context);
      }
      );
    }
  }
}
