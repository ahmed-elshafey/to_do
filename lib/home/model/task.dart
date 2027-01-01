class Task {
  static const collectionName = 'tasks';
  String id;
  String title;
  String description;
  DateTime dateTime;
  bool isDone;
  Task({this.id = '',
    required this.title,required this.description,required this.dateTime,
    this.isDone = false});
  ///convert json to object
  ///named constructor
  ///to object
  Task.fromFireStore(Map<String,dynamic> data):this(
    id: data['id'] as String,
    title: data['title'] as String,
    description: data['description'] as String,
    ///since I will take date time as int and I defined ot as DateTime
    dateTime: DateTime.fromMillisecondsSinceEpoch(data['dateTime']),
    isDone: data['isDone'] as bool
  );
  ///a function to send data to firebase
  ///convert object to json
  Map<String,dynamic> toFireStore(){
    return {
      /// 1st part is the key
      /// 2nd part is the value taken from the object of type task
      /// to json
      'id': id,
      'title': title,
      'description': description,
      'dateTime': dateTime.millisecondsSinceEpoch,///use Epoch time in case I need to do operation on the date
      'isDone': isDone
    };
  }
}