
import 'package:flutter/material.dart';
import 'package:todonevergiveup/utils/to_do_list.dart';

class ToDoUIDesign extends StatefulWidget {

  ToDoUIDesign({super.key});

  @override
  State<ToDoUIDesign> createState() => _ToDoUIDesignState();
}

class _ToDoUIDesignState extends State<ToDoUIDesign> {
  final _controller = TextEditingController();

  List toDoList = [
    ['Learn Flutter', false],
    ['Drink coffee and bulk',false],
  ];

  void checkBoxChanged(int index){
    toDoList[index][1] = !toDoList[index][1];
  }

  void saveNewTask(){
    setState(() {
      toDoList.add([_controller.text,false]);
      _controller.clear();
    });
  }
  void deleteTask(int index){
    setState(() {
      toDoList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent,
      appBar: AppBar(
        centerTitle: true,
       title:
       Text('To Do List'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: ListView.builder(
          itemCount: toDoList.length,
          itemBuilder: (BuildContext context,index){
            return TodoList(
              taskName: toDoList[index][0],
              taskCompleted: toDoList[index][1],
              onChanged: (value) => checkBoxChanged(index),
              deleteFuction: (context) =>deleteTask(index),
            );
          }
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Row(
          children: [
            Expanded(child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.lightGreenAccent,
                  hintText: 'Add a new to do item',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.green,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.lightGreen,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  )
                ),
              ),
            )),
            FloatingActionButton(
                onPressed: saveNewTask,
              child: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
