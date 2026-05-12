import 'package:equatable/equatable.dart';

class TodoState extends Equatable {
  final List<Map<String, dynamic>> tasks;

  const TodoState({required this.tasks});

  @override
  List<Object?> get props => [tasks];

  TodoState copyWith({
    List<Map<String, dynamic>>? tasks,
  }) {
    return TodoState(
      tasks: tasks ?? this.tasks,
    );
  }
}