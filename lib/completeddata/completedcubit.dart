import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/completeddata/completedstate.dart';

import '../services/database_services.dart';

class CompletedCubit extends Cubit<CompletedState> {
  final DatabaseServices database;
  CompletedCubit(this.database) : super(CompletedLoading()){
    database.completedtodos.listen((list)=>
    emit(CompletedLoaded(list)),
      onError: (e)=>emit(CompletedError(e.toString())),
    );
  }
  Future<void>deleteTodo(String id)=>
      database.deleteTodoTask(id);

}