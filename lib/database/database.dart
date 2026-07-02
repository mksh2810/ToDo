import 'package:hive_flutter/hive_flutter.dart';

class ToDoBase {
  List todoList = [];

  final _mybox = Hive.box('mybox');

  void createData() {
    todoList = [
      ['This is a test todo', false, null],
      ['This is a test todo 2', true, 'Done at 9:30 AM'],
    ];
  }

  void loadData() {
    var raw = _mybox.get('TODOLIST');
    if (raw != null) {
      todoList = List.from((raw as List).map((item) {
        if (item is List) {
          if (item.length < 3) {
            return [item[0], item[1], null];
          }
          return item;
        }
        return [item.toString(), false, null];
      }));
    }
  }

  void updateData() {
    _mybox.put('TODOLIST', todoList);
  }
}
