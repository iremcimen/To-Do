import 'package:flutter/material.dart';
import 'package:to_do/models/to_do.dart';

class TodosItem extends StatefulWidget {
  const TodosItem({
    required this.todo,
    required this.openNewTaskDialog,
    required this.onRemoveTask,
    required this.onEditTask,
    super.key,
  });
  final ToDo todo;
  final Future<void> Function(ToDo todo) openNewTaskDialog;
  final void Function(ToDo todo, int taskIndex) onRemoveTask;
  final void Function(ToDo todo, String newTitle, int taskIndex) onEditTask;

  @override
  State<TodosItem> createState() {
    return _ToDosItemState();
  }
}

class _ToDosItemState extends State<TodosItem> {
  final _formKey = GlobalKey<FormState>();
  final _newTaskController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return widget.todo.task.isNotEmpty
        ? SizedBox(
            height: double.infinity,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 16,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(widget.todo.title),
                      Spacer(),
                      OutlinedButton(
                        onPressed: () async {
                          await widget.openNewTaskDialog(widget.todo);
                          if (mounted) {
                            setState(() {});
                          }
                        },
                        child: Text("Add Task"),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.todo.task.length,
                    itemBuilder: (context, index) {
                      return Dismissible(
                        confirmDismiss: (direction) {
                          if (direction == DismissDirection.endToStart) {
                            return showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text("Delete"),
                                  content: Text("Are you sure?"),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(false);
                                      },
                                      child: Text("Cancel"),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        widget.onRemoveTask(widget.todo, index);
                                        if (mounted) {
                                          setState(() {});
                                          Navigator.of(context).pop(true);
                                        }
                                      },
                                      child: Text("Delete"),
                                    ),
                                  ],
                                );
                              },
                            );
                          } else if (direction == DismissDirection.startToEnd) {
                            return showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text('Text Edit'),
                                  content: Form(
                                    key: _formKey,
                                    child: SizedBox(
                                      height: 80,
                                      child: Column(
                                        children: [
                                          TextFormField(
                                            controller: _newTaskController,
                                            decoration: InputDecoration(
                                              label: Text('New Title'),
                                              border: OutlineInputBorder(),
                                              hintText: 'New Title',
                                            ),
                                            validator: (value) {
                                              if (_newTaskController
                                                  .text
                                                  .isEmpty) {
                                                return 'Can not be empty';
                                              }
                                              return null;
                                            },
                                          ),
                                          SizedBox(height: 15.5),
                                        ],
                                      ),
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text('Cancel'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        if (_formKey.currentState!.validate()) {
                                          widget.onEditTask(
                                            widget.todo,
                                            _newTaskController.text,
                                            index,
                                          );
                                          Navigator.pop(context);
                                          _newTaskController.clear();
                                        }
                                      },
                                      child: Text('Edit'),
                                    ),
                                  ],
                                );
                              },
                            );
                          }
                          return Future.value(false);
                        },
                        secondaryBackground: Container(
                          padding: EdgeInsets.only(right: 20),
                          alignment: AlignmentDirectional.centerEnd,
                          color: Colors.redAccent.withAlpha(190),
                          child: Icon(Icons.delete),
                        ),
                        background: Container(
                          padding: EdgeInsets.only(left: 20),
                          alignment: AlignmentDirectional.centerStart,
                          color: Colors.amber.withAlpha(190),
                          child: Icon(Icons.adjust),
                        ),
                        onDismissed: (direction) {
                          widget.onRemoveTask(widget.todo, index);
                          if (mounted) {
                            setState(() {});
                          }
                        },
                        key: ValueKey(widget.todo.task[index].taskName),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Card(
                            color: widget.todo.task[index].isDone
                                ? const Color.fromARGB(191, 76, 175, 79)
                                : null,
                            child: ListTile(
                              leading: widget.todo.task[index].isDone
                                  ? Text(
                                      widget.todo.task[index].taskName,
                                      style: TextStyle(
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    )
                                  : Text(widget.todo.task[index].taskName),
                              trailing: Checkbox(
                                value: widget.todo.task[index].isDone,
                                onChanged: (value) {
                                  setState(() {
                                    widget.todo.task[index].isDone = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          )
        : SizedBox(
            height: double.infinity,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 16,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(widget.todo.title),
                      Spacer(),
                      OutlinedButton(
                        onPressed: () async {
                          await widget.openNewTaskDialog(widget.todo);
                          if (mounted) {
                            setState(() {});
                          }
                        },
                        child: Text("Add Task"),
                      ),
                    ],
                  ),
                ),
                SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 200),
                      Text('List is empty, Add new task!'),
                    ],
                  ),
                ),
              ],
            ),
          );
  }
}
