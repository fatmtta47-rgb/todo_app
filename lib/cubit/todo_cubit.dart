import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(const TodoState(tasks: []));

  void addTask(String title) {
    if (title.isEmpty) return;

    final updatedTasks = List<Map<String, dynamic>>.from(state.tasks);
    updatedTasks.add({
      'title': title,
      'completed': false,
    });

    emit(state.copyWith(tasks: updatedTasks));
  }

  void toggleTask(int index) {
    final updatedTasks = List<Map<String, dynamic>>.from(state.tasks);
    updatedTasks[index]['completed'] =
    !updatedTasks[index]['completed'];

    emit(state.copyWith(tasks: updatedTasks));
  }

  void deleteTask(int index) {
    final updatedTasks = List<Map<String, dynamic>>.from(state.tasks);
    updatedTasks.removeAt(index);

    emit(state.copyWith(tasks: updatedTasks));
  }
}