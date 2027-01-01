
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import 'package:to_do/firebase_utils.dart';
import 'package:to_do/providers/app_config_provider.dart';

import '../../providers/user_provider.dart';
import '../app_colors.dart';
import '../model/task.dart';
import 'edit_task_bottom_sheet.dart';


class TaskListItem extends StatefulWidget {
  final Task task;
  TaskListItem({super.key, required this.task});

  @override
  State<TaskListItem> createState() => _TaskListItemState();
}

class _TaskListItemState extends State<TaskListItem> {
  Task get task => widget.task;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);
    final isDone = task.isDone ?? false;

    return Container(
      margin: EdgeInsets.all(12),
      child: Slidable(
        key: ValueKey(task.id),
        startActionPane: ActionPane(
          extentRatio: 0.25,
          motion: const DrawerMotion(),
          children: [
            SlidableAction(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              onPressed: (context) {
                /// delete task
                FirebaseUtils.deleteTaskToFireStore(
                    task, userProvider.currentUser!.id!)
                    .then((value) {
                  provider.getAllTasksFromFireStore(
                      userProvider.currentUser!.id!);
                  print('Task deleted successfully');
                }).timeout(Duration(seconds: 1), onTimeout: () {
                  provider.getAllTasksFromFireStore(
                      userProvider.currentUser!.id!);
                });
              },
              backgroundColor: AppColors.redColor,
              foregroundColor: AppColors.whiteColor,
              icon: Icons.delete,
              label: 'Delete',
            ),
          ],
        ),
        /// edit task
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (context) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: EditTaskBottomSheet(task: task),
                );
              },
            );
          },child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                margin: EdgeInsets.all(12),
                color: isDone ? AppColors.greenColor : AppColors.primaryLightColor,
                height: MediaQuery.of(context).size.height * 0.1,
                width: 3,
              ),
              SizedBox(width: 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      task.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: isDone
                            ? AppColors.greenColor
                            : AppColors.primaryLightColor,
                      ),
                    ),
                    Text(
                      task.description,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: isDone ? AppColors.greenColor : null,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all<Color>(
                    isDone ? AppColors.greenColor : AppColors.primaryLightColor,
                  ),
                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
                onPressed: () {
                  setState(() => task.isDone = !isDone);

                  FirebaseUtils.getTasksCollection(
                      userProvider.currentUser!.id!)
                      .doc(task.id)
                      .update({'isDone': task.isDone})
                      .catchError((e) => print('Update failed: $e'));
                },
                child: Icon(Icons.check, size: 30),
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}