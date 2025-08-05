import 'package:get/get.dart';

class Task {
  String title;
  bool isCompleted;
  Task({required this.title, this.isCompleted = false});
}

class TaskController extends GetxController {
  var tasks = <Task>[].obs;

  void addTask(String title) {
    if (title.trim().isNotEmpty) {
      tasks.add(Task(title: title));
    }
  }

  void toggleTask(int index) {
    tasks[index].isCompleted = !tasks[index].isCompleted;
    tasks.refresh();
  }

  void deleteTask(int index) {
    tasks.removeAt(index);
  }
}
