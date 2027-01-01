import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:to_do/home/model/my_user.dart';

import 'home/model/task.dart';

class FirebaseUtils {
  static CollectionReference<Task> getTasksCollection(String uId){
    return getUsersCollection().doc(uId).collection(Task.collectionName).
    /// withConverter => allow me to use oop conecpts (objects) with firebase
    withConverter<Task>(
      ///snapshot => object from the document stored in the firebase
      ///options => if i want to do something using firebase options
      ///Task.fromFireStore => use the method fromFireStore
        fromFirestore: ((snapshot, options) => Task.fromFireStore(snapshot.data()!)),
        ///task => object from the class task
        ///options => if i want to do something using firebase options
        /// task.toFireStore()) => use the method toFireStore
        toFirestore: (task, options) => task.toFireStore());
  }
  static Future<void> addTaskToFireStore(Task task, String uId){
    var taskCollection = getTasksCollection(uId); ///create collection
    DocumentReference<Task> taskDocRef = taskCollection.doc(); ///create Document
    task.id = taskDocRef.id;///set the auto id to the task id
    return taskDocRef.set(task);///assign the data (task) in the firebase
  }
  static Future<void> deleteTaskToFireStore(Task task,String uId){
    return getTasksCollection(uId).doc(task.id).delete();
  }

  static CollectionReference<MyUser> getUsersCollection(){
    return FirebaseFirestore.instance.collection(MyUser.collectionName).
    /// withConverter => allow me to use oop conecpts (objects) with firebase
    withConverter<MyUser>(
      ///snapshot => object from the document stored in the firebase
      ///options => if i want to do something using firebase options
      ///Task.fromFireStore => use the method fromFireStore
        fromFirestore: ((snapshot, options) => MyUser.fromFireStore(snapshot.data()!)),
        ///task => object from the class task
        ///options => if i want to do something using firebase options
        /// task.toFireStore()) => use the method toFireStore
        toFirestore: (myUser, options) => myUser.toFireStore());
  }
  static Future<void> addUserToFireStore(MyUser myUser){
    return getUsersCollection().doc(myUser.id).set(myUser);
  }
  static Future<MyUser?> readFromFireStore(String uId) async{
    var querySnapshot = await getUsersCollection().doc(uId).get();
    return querySnapshot.data();
  }


  static Future<void> updateTaskInFireStore(Task task, String uId) {
    return getTasksCollection(uId)
        .doc(task.id)
        .update(task.toFireStore());
  }
}