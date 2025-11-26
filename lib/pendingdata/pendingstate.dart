import 'package:todoapp/model/todo_model.dart';

abstract class PendingState {}
class PendingLoading extends PendingState{}
class PendingLoaded extends PendingState{
  final List<TodoModel> todos;
  PendingLoaded(this.todos);
}
class PendingError extends PendingState{
  final String message;
  PendingError(this.message);

}