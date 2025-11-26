import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/completeddata/completedcubit.dart';
import 'package:todoapp/completeddata/completedstate.dart';


class CompletedWidget extends StatelessWidget {
  const CompletedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CompletedCubit, CompletedState>(
      builder: (context, state) {
        if (state is CompletedLoading) {
          return Center(child: CircularProgressIndicator(color: Colors.white));
        } else if (state is CompletedLoaded) {
          final todos = state.todos;
          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index];
              final dt = todo.timeStamp.toDate();
              return Container(
                margin: EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: Colors.white54,
                    borderRadius: BorderRadius.circular(10)),
                child: Slidable(
                  key: ValueKey(todo.id),
                  endActionPane: ActionPane(
                    motion: DrawerMotion(),
                    children: [
                      SlidableAction(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        icon: Icons.delete,
                        label: "Delete",
                        onPressed: (_) =>
                            context.read<CompletedCubit>().deleteTodo(todo.id),
                      )
                    ],
                  ),
                  child: ListTile(
                    title: Text(
                      todo.title,
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.lineThrough),
                    ),
                    subtitle: Text(
                      todo.description,
                      style: TextStyle(decoration: TextDecoration.lineThrough),
                    ),
                    trailing: Text('${dt.day}/${dt.month}/${dt.year}',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              );
            },
          );
        } else if (state is CompletedError) {
          return Center(
              child: Text(state.message, style: TextStyle(color: Colors.red)));
        }
        return SizedBox();
      },
    );
  }
}
