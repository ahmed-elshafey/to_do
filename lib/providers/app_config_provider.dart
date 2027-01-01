import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../firebase_utils.dart';
import '../home/model/task.dart';

class AppConfigProvider extends ChangeNotifier{
  ///22/12/2026 start
  List<Task> tasksList = [];
  var selectDate = DateTime.now();
  ///22/12/2026 end
  /// The data that it's change will effect in more than 1 widget
  String appLanguage = "en";
  ThemeMode appTheme = ThemeMode.dark;

  /// A function takes parameter (The data that it's change will effect in more than 1 widget)
  /// The body of the function contains the change
  void changeLanguage(String newLanguage){
    if(appLanguage==newLanguage){
      return;
    }
    appLanguage=newLanguage;
    notifyListeners();
  }

  /// A function takes parameter (The data that it's change will effect in more than 1 widget)
  /// The body of the function contains the change
  void changeTheme(ThemeMode newMode ){
    if(appTheme == newMode){
      return;
    }
    appTheme = newMode;
    notifyListeners();
  }
/// A condition to know if the app in the Dark mode or not
  bool isDarkMode(){
    return appTheme == ThemeMode.dark;
  }
  ///22/12/2026 start
  void getAllTasksFromFireStore(String uId) async{
    QuerySnapshot<Task> querySnapshot = await FirebaseUtils.getTasksCollection(uId).get(); ///get the documents
    /// List<Task>   List<QuerySnapshot<Task>>
    /// create map to change the type of list
    tasksList = querySnapshot.docs.map((doc){
      return doc.data();
    }).toList();

    ///filter all tasks => select date
    tasksList = tasksList.where((task){
      if(selectDate.day == task.dateTime.day &&
          selectDate.month == task.dateTime.month &&
          selectDate.year == task.dateTime.year ) {
        return true;
      }
      return false;
    }).toList();

    /// sorting task => select date
    tasksList.sort((Task task1, Task task2){
      return task1.dateTime.compareTo(task2.dateTime);
    });




    notifyListeners();
  }
  /// to change the select date
  void changeSelectDate(DateTime newSelectDate ,String uId){
    selectDate = newSelectDate;
    getAllTasksFromFireStore(uId);
    notifyListeners();
  }
  ///22/12/2026 end
}