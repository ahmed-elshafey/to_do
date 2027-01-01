
import 'package:flutter/material.dart';

class DialogUtils {
  static void showLoading({required BuildContext context,required String message}){
    showDialog(
      /// the dialog can't be removed by user
      barrierDismissible: false,
        context: context,
        builder: (context){
          return AlertDialog(
            content: Row(
              children: [
                CircularProgressIndicator(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(message),
                ),
              ],
            ),
          );
        }
    );
  }

  static void hideLoading(BuildContext context){
    Navigator.pop(context);
  }

  static void showMessage({required BuildContext context,required String content,
    String title = '',
    String? positiveActionName, Function? positiveAction,
    String? negativeActionName, Function? negativeAction}){
    List<Widget> actions = [];
    if (positiveActionName != null){
      actions.add(
          TextButton(onPressed: (){
        Navigator.pop(context);
        positiveAction?.call();
      }, child: Text(positiveActionName)));
    }
    if (negativeActionName != null){
      actions.add(
          TextButton(onPressed: (){
            Navigator.pop(context);
            negativeAction?.call();
          }, child: Text(negativeActionName)));
    }
    showDialog(
      /// the dialog can't be removed by user
       // barrierDismissible: false,
        context: context,
        builder: (context){
          return AlertDialog(
            content: Text(content),
            title: Text(title, style: Theme.of(context).textTheme.titleMedium,),
            actions: actions,
          );
        }
    );
  }
}