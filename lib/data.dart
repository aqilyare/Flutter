import 'package:flutter/material.dart';

class Task {
  final String title;
  bool isDone;

  Task({required this.title, required this.isDone});
}

class TaskProvider extends ChangeNotifier {
  List<Task> tasksList = [Task(title: "Learning flutter", isDone: true)];
  add(Task task) {
    tasksList.add(task);
    notifyListeners();
  }

  delete(int index) {
    tasksList.removeAt(index);
    notifyListeners();
  }

  complete(int index, bool value) {
    tasksList[index].isDone = value;

    notifyListeners();
  }
}
