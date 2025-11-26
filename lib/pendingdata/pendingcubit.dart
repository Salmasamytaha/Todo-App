import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/pendingdata/pendingstate.dart';
import 'package:todoapp/services/database_services.dart';

class PendingCubit extends Cubit<PendingState> {
  final DatabaseServices database;
  PendingCubit(this.database):super(PendingLoading()){
    database.todos.listen((list)=>emit(PendingLoaded(list)),
    onError: (e)=>emit(PendingError(e.toString())),
    );
  }
  Future<void>addTodo(String title,String description)=>
      database.addTodoTask(title, description);
  Future <void>updateTodo(String id,String title,String description)=>
      database.updateTodo(id, title, description);
  Future<void>updateStatus(String id,bool completed)=>
      database.updateTodoStatus(id, completed);
  Future<void>deleteTodo(String id)=>
      database.deleteTodoTask(id);

}