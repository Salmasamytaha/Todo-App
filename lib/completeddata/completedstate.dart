import '../model/todo_model.dart';

abstract class CompletedState {}
class CompletedLoading extends CompletedState{}
class CompletedLoaded extends CompletedState{
  final List<TodoModel> todos;
  CompletedLoaded(this.todos);
}
class CompletedError extends CompletedState{
  final String message;
  CompletedError(this.message);

}