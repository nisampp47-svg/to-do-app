import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TodoList extends StatelessWidget {
  const TodoList({
    super.key,
    required this.taskName,
    required this.taskCompleted,
    this.onChanged, this.deleteFuction,
  });

  final String taskName;
  final bool taskCompleted;
  final Function(bool?)? onChanged;
  final Function(BuildContext)? deleteFuction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 20, right: 20, left: 20, bottom: 0),

      child: Slidable(
        endActionPane: ActionPane(
          motion: ScrollMotion(),
          children: [
            SlidableAction(
              onPressed: deleteFuction,
              icon: Icons.delete,
              backgroundColor: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
          ],
        ),

        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Checkbox(value: taskCompleted, onChanged: onChanged,
              checkColor: Colors.black,
              activeColor: Colors.white,
                side: BorderSide(
                  color: Colors.lightGreen,
                  width: 2,
                ),
              ),
              Text(
                taskName,
                style:  TextStyle(color: Colors.white, fontSize: 18,
                decoration: taskCompleted
                    ? TextDecoration.lineThrough
                :TextDecoration.none),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
