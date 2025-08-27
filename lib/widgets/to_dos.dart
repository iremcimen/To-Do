import 'package:flutter/material.dart';
import 'package:to_do/models/to_do.dart';
import 'package:to_do/models/to_do_task.dart';
import 'package:to_do/widgets/new_to_dos.dart';
import 'package:to_do/widgets/to_dos_list/to_do_item.dart';
import 'package:to_do/widgets/to_dos_list/to_dos_list.dart';

class ToDos extends StatefulWidget {
  const ToDos({super.key});
  @override
  State<ToDos> createState() {
    return _ToDosState();
  }
}

class _ToDosState extends State<ToDos> {
  final _newTaskController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final List<ToDo> _registeredToDo = [];

  void _openSelectedListTaskManageScreen(ToDo todo) {
    showModalBottomSheet(
      scrollControlDisabledMaxHeightRatio: 0.9,
      showDragHandle: true,
      context: context,
      builder: (context) {
        return TodosItem(
          todo: todo,
          openNewTaskDialog: _openAddTaskDialog,
          onRemoveTask: _removeTask,
          onEditTask: _editTask,
        );
      },
    );
  }

  void _addNewTask(String taskName, ToDo todo) {
    setState(() {
      todo.task.add(ToDoTask(taskName: taskName));
    });
  }

  void _removeTask(ToDo todo, int taskIndex) {
    setState(() {
      todo.task.removeAt(taskIndex);
    });
  }

  Future<void> _openAddTaskDialog(ToDo todo) async {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Form(
          key: _formKey,
          child: TextFormField(
            validator: (value) {
              if (_newTaskController.text.isEmpty) {
                return "Can not be empty";
              }
              return null;
            },
            controller: _newTaskController,
            maxLength: 50,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: "Add Task",
              label: Text("Task"),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                _addNewTask(_newTaskController.text, todo);
                Navigator.pop(context);
                _newTaskController.clear();
              }
            },
            child: Text("Save Task"),
          ),
        ],
      ),
    );
  }

  void _addNewToDosManageScreen() {
    showModalBottomSheet(
      showDragHandle: true,
      scrollControlDisabledMaxHeightRatio: 0.9,
      context: context,
      builder: (context) {
        return NewToDos(onSaveNewToDos: _saveNewToDos);
      },
    );
  }

  void _saveNewToDos(ToDo todo) {
    setState(() {
      _registeredToDo.add(todo);
    });
  }

  void _removeToDo(ToDo todo) {
    setState(() {
      _registeredToDo.remove(todo);
    });
  }

  void _editToDo(ToDo todo, newTitle, newCategory) {
    setState(() {
      todo.title = newTitle;
      todo.category = newCategory;
    });
  }

  void _editTask(ToDo todo, String newTitle, int taskIndex) {
    setState(() {
      todo.task[taskIndex].taskName = newTitle;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget mainContent = Center(
      child: Text('No To Dos found start adding some!'),
    );

    if (_registeredToDo.isNotEmpty) {
      mainContent = TodosList(
        toDosList: _registeredToDo,
        openSelectedListTask: _openSelectedListTaskManageScreen,
        onRemoveToDo: _removeToDo,
        onEditToDo: _editToDo,
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text("To Dos"),
        actions: [
          IconButton(
            onPressed: () {
              _addNewToDosManageScreen();
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Column(
        children: [
          Text(
            "To Dos List",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          Expanded(child: mainContent),
        ],
      ),
    );
  }
}
