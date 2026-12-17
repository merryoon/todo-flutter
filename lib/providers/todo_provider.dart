
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/todo.dart';

final todoProvider =
    NotifierProvider<TodoNotifier, List<Todo>>(TodoNotifier.new);

class TodoNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    return [];
  }

  void addTodo(String title, String description) {
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: description,
    );

    state = [todo, ...state];
  }

  void toggleTodo(String id) {
    state = [
      for (final todo in state)
        if (todo.id == id)
          todo.copyWith(isCompleted: !todo.isCompleted)
        else
          todo,
    ];
  }

  Todo? getTodoById(String id) {
    for (final todo in state) {
      if (todo.id == id) {
        return todo;
      }
    }
    return null;
  }
}
